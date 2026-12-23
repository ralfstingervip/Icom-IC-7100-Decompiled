; ============================================================================
; Function: sub_FFF512D3
; Address:  0xFFF512D3 - 0xFFF512F7 (size=36 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF50A8B (sub_FFF50A7E) [Code_Near_Call]
;   <- 0xFFF50AB2 (sub_FFF50AA5) [Code_Near_Call]
;   <- 0xFFF50AE9 (sub_FFF50ACC) [Code_Near_Call]
;   <- 0xFFF50C2A (sub_FFF50BFB) [Code_Near_Call]
;   <- 0xFFF52216 (sub_FFF521EF) [Code_Near_Call]
;   <- 0xFFF52272 (sub_FFF52253) [Code_Near_Call]
;   <- 0xFFF522B9 (sub_FFF5229A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EEED: '        '
; ============================================================================

sub_FFF512D3:
  ; XREF IN: 0xFFF50A8B(Code_Near_Call), 0xFFF50AB2(Code_Near_Call), 0xFFF50AE9(Code_Near_Call), 0xFFF50C2A(Code_Near_Call), 0xFFF52216(Code_Near_Call), 0xFFF52272(Code_Near_Call), 0xFFF522B9(Code_Near_Call)
  FFF512D3  5B11              movu.b  r1, r1
  FFF512D5  6101              cmp     #0, r1
  FFF512D7  10                beq.s   loc_FFF512DF  ; XREF OUT: 0xFFF512DF:loc_FFF512DF
  FFF512D8  FB129A0D0000      mov.l   #byte_D9A, r1  ; XREF OUT: 0x00000D9A:byte_D9A
  FFF512DE  0F                bra.s   loc_FFF512E5  ; XREF OUT: 0xFFF512E5:loc_FFF512E5
loc_FFF512DF:
  ; XREF IN: 0xFFF512D7(Code_Near_Jump)
  FFF512DF  FB12920D0000      mov.l   #byte_D92, r1  ; XREF OUT: 0x00000D92:byte_D92
loc_FFF512E5:
  ; XREF IN: 0xFFF512DE(Code_Near_Jump)
  FFF512E5  FB22EDEEF9FF      mov.l   #asc_FFF9EEED, r2; "        "  ; XREF OUT: 0xFFF9EEED:asc_FFF9EEED
  FFF512EB  6683              mov.l   #8, r3
  FFF512ED  050EA302          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF512F1  6101              cmp     #0, r1
  FFF512F3  FCDB10            sceq.l  r1
  FFF512F6  02                rts
