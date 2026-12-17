# Definition for singly-linked list.
# class ListNode:
#     def __init__(self, val=0, next=None):
#         self.val = val
#         self.next = next

class Solution:
    def mergeNodes(self, head: Optional[ListNode]) -> Optional[ListNode]:
        answer = ListNode()
        prevHead = None
        currHead = answer
        curr = head.next

        while curr is not None:
            if curr.val != 0:
                currHead.val += curr.val
            else:
                currHead.next = ListNode()
                prevHead = currHead
                currHead = currHead.next
            curr = curr.next

        prevHead.next = None
        return answer
