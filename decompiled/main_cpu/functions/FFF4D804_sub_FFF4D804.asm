; ============================================================================
; Function: sub_FFF4D804
; Address:  0xFFF4D804 - 0xFFF4D80A (size=30 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF2628D (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF2A69C (sub_FFF2A690) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4D804..0xFFF4D80A ---
sub_FFF4D804:
  ; XREF IN: 0xFFF2628D(Code_Near_Call), 0xFFF2A69C(Code_Near_Call)
  FFF4D804  5B22              movu.b  r2, r2
  FFF4D806  043F9A00          bra.a   loc_FFF57245  ; XREF OUT: 0xFFF57245:loc_FFF57245
; --- Chunk 0xFFF57245..0xFFF5725D ---
loc_FFF57245:
  ; XREF IN: 0xFFF4D806(Code_Near_Jump)
  FFF57245  5B23              movu.b  r2, r3
  FFF57247  755310            cmp     #10h, r3
  FFF5724A  2505              bleu.b  loc_FFF5724F  ; XREF OUT: 0xFFF5724F:loc_FFF5724F
  FFF5724C  754310            mov.l   #10h, r3
loc_FFF5724F:
  ; XREF IN: 0xFFF5724A(Code_Near_Jump)
  FFF5724F  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57255  A8CD              mov.l   0Ch[r4], r5
  FFF57257  715211            add     #11h, r5, r2
  FFF5725A  7F8F              smovf
  FFF5725C  02                rts
