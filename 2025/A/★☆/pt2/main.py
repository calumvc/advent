
class state():
    def __init__(self, body: str, pressed: int) -> None:
        self.body = body 
        self.pressed = pressed

def main():
    states, buttons, gauges = parse_data()

    print(configure(states, buttons, gauges))

def parse_data() -> tuple[list[str], list[list[list[int]]], list[list[int]]]:
    with open("puzzle") as f:
        input = [list(map(str, line.split(" "))) for line in f.read().splitlines()]

    states = [i[0].strip("[]") for i in input]
    buttons = [[list(map(int, b.strip("()").split(","))) for b in i[1:-1]] for i in input]
    gauges = [list(map(int, i[-1].strip("{}").split(","))) for i in input]

    return states, buttons, gauges

def press_button(s: state, button: list[int]) -> state:
    statelist = list(s.body)
    for number in button:
        if statelist[number] == "#": 
            statelist[number] = "." 
        else: 
            statelist[number] = "#"

    news = "".join(statelist)
    return state(news, s.pressed + 1)

def next_states(s: state, buttons: list[list[int]]) -> list[state]:
    next_states = []
    for button in buttons:
        next_states.append(press_button(s, button))

    return next_states

def bfs(statewant: str, buttons: list[list[int]]) -> int:
    presses = 0
    found = False

    state_q = []
    max = 0

    for i in range(0, len(buttons)):
        for j in range(0, len(buttons[i])):
            if buttons[i][j] > max:
                max = buttons[i][j]

    s = []
    for i in range(0, max+1):
        s.append(".")

    "".join(s)

    stat = state(s, 0)

    state_q.append(stat)
    unique_states = []

    while not found:

        if state_q[0].body == statewant:
            return state_q[0].pressed

        if state_q[0].body not in unique_states:
            unique_states.append(state_q[0].body)
            state_q += (next_states(state_q[0], buttons))

        state_q.pop(0)

        if presses > 10000000:
            return -1

    return -1

def configure(states: list[str], buttons: list[list[list[int]]], gauges: list[list[int]]) -> int:
    presses = 0

    for i, s in enumerate(states):
        presses  += bfs(s, buttons[i])

    return presses

if __name__ == '__main__':
    main()

# 447 too low
# 455 too low
# 462 not right
