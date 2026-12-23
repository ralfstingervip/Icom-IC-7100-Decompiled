; ============================================================================
; Function: sub_FFF10B47
; Address:  0xFFF10B47 - 0xFFF10B63 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10B08 (sub_FFF107BA) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
;   -> 0xFFF10B63 (sub_FFF10B63) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Jump]
; ============================================================================

sub_FFF10B47:
  ; XREF IN: 0xFFF10B08(Code_Near_Call)
  FFF10B47  05170B01          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF10B4B  6101              cmp     #0, r1
  FFF10B4D  2015              beq.b   loc_FFF10B62  ; XREF OUT: 0xFFF10B62:loc_FFF10B62
  FFF10B4F  05DA4FFF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF10B53  6101              cmp     #0, r1
  FFF10B55  1C                bne.s   loc_FFF10B59  ; XREF OUT: 0xFFF10B59:loc_FFF10B59
  FFF10B56  390D00            bsr.w   sub_FFF10B63  ; XREF OUT: 0xFFF10B63:sub_FFF10B63
loc_FFF10B59:
  ; XREF IN: 0xFFF10B55(Code_Near_Jump)
  FFF10B59  754246            mov.l   #46h, r2 ; 'F'
  FFF10B5C  6621              mov.l   #2, r1
  FFF10B5E  04814301          bra.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
loc_FFF10B62:
  ; XREF IN: 0xFFF10B4D(Code_Near_Jump)
  FFF10B62  02                rts
