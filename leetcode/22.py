class Solution:
    def generateParenthesis(self, n: int) -> List[str]:
        return list(helper("", 0, n))

def helper(acc, openParens, rem):
    if rem == 0:
        yield acc + (")" * openParens)
        return
    yield from helper(acc + "(", openParens + 1, rem - 1)
    if openParens > 0:
        yield from helper(acc + ")", openParens - 1, rem)
