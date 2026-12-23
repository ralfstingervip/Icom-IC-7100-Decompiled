; ============================================================================
; Function: sub_FFF4D1CF
; Address:  0xFFF4D1CF - 0xFFF4D1D5 (size=38 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4C7E1 (sub_FFF4C771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF4D1CF..0xFFF4D1D5 ---
sub_FFF4D1CF:
  ; XREF IN: 0xFFF4C7E1(Code_Near_Call)
  FFF4D1CF  5F22              movu.w  r2, r2
  FFF4D1D1  04FEBC00          bra.a   loc_FFF58ECF  ; XREF OUT: 0xFFF58ECF:loc_FFF58ECF
; --- Chunk 0xFFF58ECF..0xFFF58EEF ---
loc_FFF58ECF:
  ; XREF IN: 0xFFF4D1D1(Code_Near_Jump)
  FFF58ECF  5F25              movu.w  r2, r5
  FFF58ED1  FB42764A0000      mov.l   #byte_4A76, r4  ; XREF OUT: 0x00004A76:byte_4A76
  FFF58ED7  6375              mul     #7, r5
  FFF58ED9  4B54              add     r5, r4
  FFF58EDB  5845              movu.b  [r4], r5
  FFF58EDD  75552A            cmp     #2Ah, r5 ; '*'
  FFF58EE0  17                beq.s   loc_FFF58EE7  ; XREF OUT: 0xFFF58EE7:loc_FFF58EE7
  FFF58EE1  EF42              mov.l   r4, r2
  FFF58EE3  048AECFF          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
loc_FFF58EE7:
  ; XREF IN: 0xFFF58EE0(Code_Near_Jump)
  FFF58EE7  6683              mov.l   #8, r3
  FFF58EE9  754220            mov.l   #20h, r2 ; ' '
  FFF58EEC  7F88              sstr.b
  FFF58EEE  02                rts
