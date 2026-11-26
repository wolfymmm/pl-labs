using Random

function get_peak_memory_kb()
    # Структура PROCESS_MEMORY_COUNTERS для 64-бітної Windows (72 байти)
    pmc = zeros(UInt8, 72)
    # Записуємо розмір структури (cb = 72) у перші 4 байти
    reinterpret(UInt32, view(pmc, 1:4))[1] = 72
    hProcess = ccall((:GetCurrentProcess, "kernel32"), Ptr{Cvoid}, ())
    ccall((:K32GetProcessMemoryInfo, "kernel32"), Int32,
          (Ptr{Cvoid}, Ptr{UInt8}, UInt32), hProcess, pmc, 72)
    # PeakWorkingSetSize знаходиться зі зміщенням 16 байт (індекси 17..24)
    peak_bytes = reinterpret(UInt64, view(pmc, 17:24))[1]
    return peak_bytes ÷ 1024
end

function generate_sentence(filename::String)
    text = read(filename, String)
    words = split(text)
    isempty(words) && return ""

    # Побудова словника переходів: поточне слово -> вектор наступних слів
    transitions = Dict{SubString{String}, Vector{SubString{String}}}()
    for i in 1:(length(words) - 1)
        curr_word = words[i]
        next_word = words[i + 1]
        push!(get!(transitions, curr_word, SubString{String}[]), next_word)
    end

    # Вибір стартового слова
    capitalized = filter(w -> isuppercase(first(w)), words)
    current = isempty(capitalized) ? rand(words) : rand(capitalized)

    sentence = SubString{String}[current]
    for _ in 1:29
        next_options = get(transitions, current, nothing)
        (next_options === nothing || isempty(next_options)) && break

        current = rand(next_options)
        push!(sentence, current)

        if endswith(current, '.') || endswith(current, '!') || endswith(current, '?')
            break
        end
    end

    return join(sentence, " ")
end

# Прогрів JIT-компілятора перед заміром
generate_sentence("text_1000.txt")

# Основний замір
t_start = time_ns()
result_sentence = generate_sentence("text_1000.txt")
t_end = time_ns()

elapsed_ms = (t_end - t_start) / 1_000_000.0
peak_mem_kb = get_peak_memory_kb()

println("Згенероване речення:\n", result_sentence)
println("\nЧас виконання: ", round(elapsed_ms, digits=3), " мс")
println("Використана пам'ять: ", peak_mem_kb, " КБ (~", round(peak_mem_kb / 1024, digits=2), " МБ)")