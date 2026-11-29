
def main():
    machines = parse_data()

    print(routination(machines))

class machine():
    def __init__(self, name: str, outputs: list[str]) -> None:
        self.name = name
        self.outputs = outputs

    def to_string(self) -> str:
        return f"Machine: {self.name} -> {self.outputs}"

class route():
    def __init__(self, history: list[machine], future: list[machine]) -> None:
        self.history = history
        self.future = future

def parse_data() -> list[machine]:
    with open("puzzle") as f:
        machines = [machine(line[0:3], line[5:].strip(":").split(" ")) for line in f.read().splitlines()]

    return machines

def next_states(ms: list[machine], start: machine) -> list[machine]:
    want = start.outputs
    out = []
    for m in ms:
        if m.name in want:
            out.append(m)

    if "out" in start.outputs:
        out.append(machine("fin", []))

    return out

def routify(r_queue: list[route], ms: list[machine]) -> route | None:


    return None

def routination(ms: list[machine]) -> int:
    routes = 0

    mi = next(i for i, m in enumerate(ms) if m.name == "svr")
    start = ms[mi]

    ms_queue = []
    searching = True

    r_queue += routify(r_queue, next_states(ms, start))

    while searching == True:
        for m in ms_queue:
            print(len(ms_queue))
            # print(m.to_string())
            if m.name == "fin":
                routes += 1

            ms_queue += next_states(ms, m)
            ms_queue.remove(m)
            print("REMOVAL")

            if len(ms_queue) == 0:
                searching = False

    return routes

if __name__ == '__main__':
    main()
