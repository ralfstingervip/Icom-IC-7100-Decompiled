; ============================================================================
; Function: sub_FFF56FB6
; Address:  0xFFF56FB6 - 0xFFF56FD5 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF371C6 (sub_FFF37194) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56828 (sub_FFF56828) [Code_Near_Jump]
; ============================================================================

sub_FFF56FB6:
  ; XREF IN: 0xFFF371C6(Code_Near_Call)
  FFF56FB6  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF56FBC  B94D              movu.w  0Ah[r4], r5
  FFF56FBE  755589            cmp     #-77h, r5
  FFF56FC1  16                beq.s   loc_FFF56FC7  ; XREF OUT: 0xFFF56FC7:loc_FFF56FC7
  FFF56FC2  75559A            cmp     #-66h, r5
  FFF56FC5  210F              bne.b   loc_FFF56FD4  ; XREF OUT: 0xFFF56FD4:loc_FFF56FD4
loc_FFF56FC7:
  ; XREF IN: 0xFFF56FC1(Code_Near_Jump)
  FFF56FC7  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF56FCD  5C41              movu.w  [r4], r1
  FFF56FCF  6431              and     #3, r1
  FFF56FD1  3857F8            bra.w   sub_FFF56828  ; XREF OUT: 0xFFF56828:sub_FFF56828
loc_FFF56FD4:
  ; XREF IN: 0xFFF56FC5(Code_Near_Jump)
  FFF56FD4  02                rts
