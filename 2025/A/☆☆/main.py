
def main():
    states, buttons, gauges = parse_data()

def parse_data() -> tuple[list[str], list[list[list[int]]], list[list[int]]]:
    with open("puzz") as f:
        input = [list(map(str, line.split(" "))) for line in f.read().splitlines()]

    states = [i[0].strip("[]") for i in input]
    buttons = [[list(map(int, b.strip("()").split(","))) for b in i[1:-1]] for i in input]
    gauges = [list(map(int, i[-1].strip("{}").split(","))) for i in input]

    return states, buttons, gauges

if __name__ == '__main__':
    main()
