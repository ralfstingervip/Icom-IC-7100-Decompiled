; ============================================================================
; Function: sub_FFF4B029
; Address:  0xFFF4B029 - 0xFFF4B068 (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47097 (sub_FFF47001) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54F43 (sub_FFF54F43) [Code_Near_Call]
; ============================================================================

sub_FFF4B029:
  ; XREF IN: 0xFFF47097(Code_Near_Call)
  FFF4B029  6E67              pushm   r6-r7
  FFF4B02B  EF16              mov.l   r1, r6
  FFF4B02D  EF27              mov.l   r2, r7
  FFF4B02F  05149F00          bsr.a   sub_FFF54F43  ; XREF OUT: 0xFFF54F43:sub_FFF54F43
  FFF4B033  6101              cmp     #0, r1
  FFF4B035  2030              beq.b   loc_FFF4B065  ; XREF OUT: 0xFFF4B065:loc_FFF4B065
  FFF4B037  FB22BA420000      mov.l   #byte_42BA, r2  ; XREF OUT: 0x000042BA:byte_42BA
  FFF4B03D  5C23              movu.w  [r2], r3
loc_FFF4B03F:
  ; XREF IN: 0xFFF4B05D(Code_Near_Jump), 0xFFF4B063(Code_Near_Jump)
  FFF4B03F  5B77              movu.b  r7, r7
  FFF4B041  6107              cmp     #0, r7
  FFF4B043  2022              beq.b   loc_FFF4B065  ; XREF OUT: 0xFFF4B065:loc_FFF4B065
  FFF4B045  FD3865            movu.b  [r6+], r5
  FFF4B048  FB42D83F0000      mov.l   #byte_3FD8, r4  ; XREF OUT: 0x00003FD8:byte_3FD8
  FFF4B04E  FE0345            mov.b   r5, [r3, r4]
  FFF4B051  6213              add     #1, r3
  FFF4B053  D323              mov.w   r3, [r2]
  FFF4B055  5F33              movu.w  r3, r3
  FFF4B057  6017              sub     #1, r7
  FFF4B059  7603E202          cmp     #2E2h, r3
  FFF4B05D  23E2              bltu.b  loc_FFF4B03F  ; XREF OUT: 0xFFF4B03F:loc_FFF4B03F
  FFF4B05F  6603              mov.l   #0, r3
  FFF4B061  D323              mov.w   r3, [r2]
  FFF4B063  2EDC              bra.b   loc_FFF4B03F  ; XREF OUT: 0xFFF4B03F:loc_FFF4B03F
loc_FFF4B065:
  ; XREF IN: 0xFFF4B035(Code_Near_Jump), 0xFFF4B043(Code_Near_Jump)
  FFF4B065  3F6702            rtsd    #8, r6-r7
