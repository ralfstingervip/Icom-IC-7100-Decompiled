; ============================================================================
; Function: sub_FFF3A8FA
; Address:  0xFFF3A8FA - 0xFFF3A919 (size=31 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF07212 (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF07922 (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF3A1EC (sub_FFF3A1B3) [Code_Near_Call]
; ============================================================================

sub_FFF3A8FA:
  ; XREF IN: 0xFFF07212(Code_Near_Call), 0xFFF07922(Code_Near_Call), 0xFFF3A1EC(Code_Near_Call)
  FFF3A8FA  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A900  595432            movu.b  32h[r5], r4
  FFF3A903  EF13              mov.l   r1, r3
  FFF3A905  FDD945            shll    #19h, r4, r5
  FFF3A908  69C5              shlr    #1Ch, r5
  FFF3A90A  6435              and     #3, r5
  FFF3A90C  6601              mov.l   #0, r1
  FFF3A90E  6125              cmp     #2, r5
  FFF3A910  16                beq.s   loc_FFF3A916  ; XREF OUT: 0xFFF3A916:loc_FFF3A916
  FFF3A911  5B33              movu.b  r3, r3
  FFF3A913  6103              cmp     #0, r3
  FFF3A915  1B                bne.s   loc_FFF3A918  ; XREF OUT: 0xFFF3A918:loc_FFF3A918
loc_FFF3A916:
  ; XREF IN: 0xFFF3A910(Code_Near_Jump)
  FFF3A916  6611              mov.l   #1, r1
loc_FFF3A918:
  ; XREF IN: 0xFFF3A915(Code_Near_Jump)
  FFF3A918  02                rts
