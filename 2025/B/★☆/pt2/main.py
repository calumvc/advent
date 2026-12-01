from enum import Enum

def main():
    machines = parse_data()

    print(routination(machines))

class machine():
    def __init__(self, name: str, outputs: list[str]) -> None:
        self.name = name
        self.outputs = outputs

    def to_string(self) -> str:
        return f"Machine: {self.name} -> {self.outputs}"

class status(Enum):
    DONE = 1
    ONGOING = 2
    CANCELLED = 3

class route():
    def __init__(self, history: list[machine], curr: machine, future: list[machine], status: status) -> None:
        self.history = history
        self.curr = curr
        self.future = future 
        self.status = status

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

def routination(ms: list[machine]) -> int:
    routes = 0
    route_store = []

    mi = next(i for i, m in enumerate(ms) if m.name == "svr")
    start = ms[mi]

    searching = True

    r = route([start], start, [], status.ONGOING)

    r.future = next_states(ms, r.curr)

    route_store.append(r)
    route_store += r.future

    current_route = r
    while searching == True:

        for rt in current_route.future:
            m = rt
            nexts = next_states(ms, m)
            for n in nexts:
                hist = current_route.history
                hist.append(current_route.curr)
                route_store += [(route(hist, n, [], status.ONGOING))]

            if nexts == []:
                current_route = route_store

    return routes

if __name__ == '__main__':
    main()
