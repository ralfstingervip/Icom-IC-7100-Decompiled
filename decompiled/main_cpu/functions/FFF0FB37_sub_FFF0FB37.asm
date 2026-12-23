; ============================================================================
; Function: sub_FFF0FB37
; Address:  0xFFF0FB37 - 0xFFF0FB52 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C884 (sub_FFF1C774) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0FB06 (sub_FFF0FB06) [Code_Near_Call]
; ============================================================================

sub_FFF0FB37:
  ; XREF IN: 0xFFF1C884(Code_Near_Call)
  FFF0FB37  6E67              pushm   r6-r7
  FFF0FB39  6607              mov.l   #0, r7
  FFF0FB3B  FB6277C10000      mov.l   #byte_C177, r6  ; XREF OUT: 0x0000C177:byte_C177
loc_FFF0FB41:
  ; XREF IN: 0xFFF0FB4D(Code_Near_Jump)
  FFF0FB41  EF71              mov.l   r7, r1
  FFF0FB43  39C3FF            bsr.w   sub_FFF0FB06  ; XREF OUT: 0xFFF0FB06:sub_FFF0FB06
  FFF0FB46  6217              add     #1, r7
  FFF0FB48  FD2061            mov.b   r1, [r6+]
  FFF0FB4B  6177              cmp     #7, r7
  FFF0FB4D  29F4              blt.b   loc_FFF0FB41  ; XREF OUT: 0xFFF0FB41:loc_FFF0FB41
  FFF0FB4F  3F6702            rtsd    #8, r6-r7
