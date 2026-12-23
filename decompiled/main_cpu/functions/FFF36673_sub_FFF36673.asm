; ============================================================================
; Function: sub_FFF36673
; Address:  0xFFF36673 - 0xFFF36683 (size=49 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF366D2 (sub_FFF366B6) [Code_Near_Call]
;   <- 0xFFF366EE (sub_FFF366E3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF04C68 (sub_FFF04C68) [Code_Near_Call]
;   -> 0xFFF3F6A2 (sub_FFF3F6A2) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF36673..0xFFF36683 ---
sub_FFF36673:
  ; XREF IN: 0xFFF366D2(Code_Near_Call), 0xFFF366EE(Code_Near_Call)
  FFF36673  052F9000          bsr.a   sub_FFF3F6A2  ; XREF OUT: 0xFFF3F6A2:sub_FFF3F6A2
  FFF36677  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF3667D  EF12              mov.l   r1, r2
  FFF3667F  5851              movu.b  [r5], r1
  FFF36681  2ED1              bra.b   loc_FFF36652  ; XREF OUT: 0xFFF36652:loc_FFF36652
; --- Chunk 0xFFF36652..0xFFF36673 ---
loc_FFF36652:
  ; XREF IN: 0xFFF36681(Code_Near_Jump)
  FFF36652  7EA6              push.l  r6
  FFF36654  5B22              movu.b  r2, r2
  FFF36656  6102              cmp     #0, r2
  FFF36658  2118              bne.b   loc_FFF36670  ; XREF OUT: 0xFFF36670:loc_FFF36670
  FFF3665A  5B11              movu.b  r1, r1
  FFF3665C  050CE6FC          bsr.a   sub_FFF04C68  ; XREF OUT: 0xFFF04C68:sub_FFF04C68
  FFF36660  FB62A0C10000      mov.l   #byte_C1A0, r6  ; XREF OUT: 0x0000C1A0:byte_C1A0
  FFF36666  4B16              add     r1, r6
  FFF36668  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF3666E  C056              mov.b   [r5], [r6]
loc_FFF36670:
  ; XREF IN: 0xFFF36658(Code_Near_Jump)
  FFF36670  3F6601            rtsd    #4, r6-r6
