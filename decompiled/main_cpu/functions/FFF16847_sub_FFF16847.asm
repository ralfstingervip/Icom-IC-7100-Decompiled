; ============================================================================
; Function: sub_FFF16847
; Address:  0xFFF16847 - 0xFFF16879 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2420F (sub_FFF2420F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF167FC (sub_FFF167FC) [Code_Near_Call]
;   -> 0xFFF16879 (sub_FFF16879) [Code_Near_Call]
; ============================================================================

sub_FFF16847:
  ; XREF IN: 0xFFF2420F(Code_Near_Call)
  FFF16847  FB2250050000      mov.l   #byte_550, r2  ; XREF OUT: 0x00000550:byte_550
  FFF1684D  5924AE            movu.b  0AEh[r2], r4
  FFF16850  FB32FA050000      mov.l   #byte_5FA, r3  ; XREF OUT: 0x000005FA:byte_5FA
  FFF16856  FEC435            movu.b  [r4, r3], r5
  FFF16859  6104              cmp     #0, r4
  FFF1685B  11                beq.s   loc_FFF16864  ; XREF OUT: 0xFFF16864:loc_FFF16864
  FFF1685C  755520            cmp     #20h, r5 ; ' '
  FFF1685F  1A                bne.s   loc_FFF16869  ; XREF OUT: 0xFFF16869:loc_FFF16869
  FFF16860  399CFF            bsr.w   sub_FFF167FC  ; XREF OUT: 0xFFF167FC:sub_FFF167FC
  FFF16863  0E                bra.s   loc_FFF16869  ; XREF OUT: 0xFFF16869:loc_FFF16869
loc_FFF16864:
  ; XREF IN: 0xFFF1685B(Code_Near_Jump)
  FFF16864  755520            cmp     #20h, r5 ; ' '
  FFF16867  200F              beq.b   loc_FFF16876  ; XREF OUT: 0xFFF16876:loc_FFF16876
loc_FFF16869:
  ; XREF IN: 0xFFF1685F(Code_Near_Jump), 0xFFF16863(Code_Near_Jump)
  FFF16869  FB2250050000      mov.l   #byte_550, r2  ; XREF OUT: 0x00000550:byte_550
  FFF1686F  F924AF00          mov.b   #0, 0AFh[r2]
  FFF16873  390600            bsr.w   sub_FFF16879  ; XREF OUT: 0xFFF16879:sub_FFF16879
loc_FFF16876:
  ; XREF IN: 0xFFF16867(Code_Near_Jump)
  FFF16876  6601              mov.l   #0, r1
  FFF16878  02                rts
