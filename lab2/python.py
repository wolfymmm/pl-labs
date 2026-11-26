import ctypes
import ctypes.wintypes
import random
import time
from collections import defaultdict


class PROCESS_MEMORY_COUNTERS(ctypes.Structure):
    _fields_ = [
        ("cb", ctypes.wintypes.DWORD),
        ("PageFaultCount", ctypes.wintypes.DWORD),
        ("PeakWorkingSetSize", ctypes.c_size_t),
        ("WorkingSetSize", ctypes.c_size_t),
        ("QuotaPeakPagedPoolUsage", ctypes.c_size_t),
        ("QuotaPagedPoolUsage", ctypes.c_size_t),
        ("QuotaPeakNonPagedPoolUsage", ctypes.c_size_t),
        ("QuotaNonPagedPoolUsage", ctypes.c_size_t),
        ("PagefileUsage", ctypes.c_size_t),
        ("PeakPagefileUsage", ctypes.c_size_t),
    ]


def get_peak_memory_kb() -> int:
    pmc = PROCESS_MEMORY_COUNTERS()
    pmc.cb = ctypes.sizeof(PROCESS_MEMORY_COUNTERS)
    h_process = ctypes.windll.kernel32.GetCurrentProcess()
    ctypes.windll.psapi.GetProcessMemoryInfo(
        h_process, ctypes.byref(pmc), pmc.cb
    )
    return pmc.PeakWorkingSetSize // 1024


def generate_sentence(filename: str) -> str:
    with open(filename, "r", encoding="utf-8") as f:
        text = f.read()

    words = text.split()
    if not words:
        return ""

    # Побудова хеш-таблиці переходів
    transitions: dict[str, list[str]] = defaultdict(list)
    for i in range(len(words) - 1):
        transitions[words[i]].append(words[i + 1])

    # Вибір стартового слова
    capitalized = [w for w in words if w[0].isupper()]
    current = random.choice(capitalized if capitalized else words)

    sentence = [current]
    for _ in range(29):
        next_options = transitions.get(current)
        if not next_options:
            break

        current = random.choice(next_options)
        sentence.append(current)

        if current.endswith((".", "!", "?")):
            break

    return " ".join(sentence)


if __name__ == "__main__":
    t_start = time.perf_counter()
    result_sentence = generate_sentence("text_1000.txt")
    t_end = time.perf_counter()

    elapsed_ms = (t_end - t_start) * 1000
    peak_mem_kb = get_peak_memory_kb()

    print(f"Згенероване речення:\n{result_sentence}\n")
    print(f"Час виконання: {elapsed_ms:.3f} мс")
    print(f"Використана пам'ять: {peak_mem_kb} КБ (~{peak_mem_kb / 1024:.2f} МБ)")