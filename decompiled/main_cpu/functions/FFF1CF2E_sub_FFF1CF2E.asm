; ============================================================================
; Function: sub_FFF1CF2E
; Address:  0xFFF1CF2E - 0xFFF1CF3E (size=37 bytes, chunks=2)
; Callers (7):
;   <- 0xFFF0374A (sub_FFF03742) [Code_Near_Call]
;   <- 0xFFF09BBF (sub_FFF09BBD) [Code_Near_Call]
;   <- 0xFFF09BE6 (sub_FFF09BC6) [Code_Near_Call]
;   <- 0xFFF09C68 (sub_FFF09C4D) [Code_Near_Call]
;   <- 0xFFF09C80 (sub_FFF09C73) [Code_Near_Call]
;   <- 0xFFF349A1 (sub_FFF34991) [Code_Near_Call]
;   <- 0xFFF349CE (sub_FFF349BE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF34AA5 (sub_FFF34AA5) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF1CF2E..0xFFF1CF3E ---
sub_FFF1CF2E:
  ; XREF IN: 0xFFF0374A(Code_Near_Call), 0xFFF09BBF(Code_Near_Call), 0xFFF09BE6(Code_Near_Call), 0xFFF09C68(Code_Near_Call), 0xFFF09C80(Code_Near_Call), 0xFFF349A1(Code_Near_Call), 0xFFF349CE(Code_Near_Call)
  FFF1CF2E  FB52B8D50000      mov.l   #byte_D5B8, r5  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1CF34  C351              mov.b   r1, [r5]
  FFF1CF36  056F7B01          bsr.a   sub_FFF34AA5  ; XREF OUT: 0xFFF34AA5:sub_FFF34AA5
  FFF1CF3A  04628A04          bra.a   loc_FFF6599C  ; XREF OUT: 0xFFF6599C:loc_FFF6599C
; --- Chunk 0xFFF6599C..0xFFF659B1 ---
loc_FFF6599C:
  ; XREF IN: 0xFFF1CF3A(Code_Near_Jump)
  FFF6599C  754310            mov.l   #10h, r3
  FFF6599F  FB42E478F8FF      mov.l   #unk_FFF878E4, r4  ; XREF OUT: 0xFFF878E4:unk_FFF878E4
loc_FFF659A5:
  ; XREF IN: 0xFFF659AE(Code_Near_Jump)
  FFF659A5  EC45              mov.l   [r4], r5
  FFF659A7  6284              add     #8, r4
  FFF659A9  F85400            mov.b   #0, [r5]
  FFF659AC  6013              sub     #1, r3
  FFF659AE  21F7              bne.b   loc_FFF659A5  ; XREF OUT: 0xFFF659A5:loc_FFF659A5
  FFF659B0  02                rts
