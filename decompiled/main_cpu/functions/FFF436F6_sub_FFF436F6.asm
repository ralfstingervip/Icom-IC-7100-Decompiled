; ============================================================================
; Function: sub_FFF436F6
; Address:  0xFFF436F6 - 0xFFF43730 (size=58 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2249E (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF23B49 (sub_FFF23B13) [Code_Near_Call]
;   <- 0xFFF3A7EC (sub_FFF3A7DD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF4384F (sub_FFF4384F) [Code_Near_Call]
;   -> 0xFFF3EF09 (sub_FFF3EF09) [Code_Near_Jump]
; ============================================================================

sub_FFF436F6:
  ; XREF IN: 0xFFF2249E(Code_Near_Call), 0xFFF23B49(Code_Near_Call), 0xFFF3A7EC(Code_Near_Call)
  FFF436F6  7EA6              push.l  r6
  FFF436F8  FB6234BF0000      mov.l   #byte_BF34, r6  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF436FE  5B14              movu.b  r1, r4
  FFF43700  B069              movu.b  1[r6], r1
  FFF43702  6693              mov.l   #9, r3
  FFF43704  6602              mov.l   #0, r2
  FFF43706  055875FD          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF4370A  FB421476F8FF      mov.l   #unk_FFF87614, r4  ; XREF OUT: 0xFFF87614:unk_FFF87614
  FFF43710  FE6145            mov.l   [r1, r4], r5
  FFF43713  FB22BFD30000      mov.l   #byte_D3BF, r2  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF43719  8069              mov.b   r1, 1[r6]
  FFF4371B  E325              mov.l   r5, [r2]
  FFF4371D  712124            add     #24h, r2, r1 ; '$'
  FFF43720  754324            mov.l   #24h, r3 ; '$'
  FFF43723  7F8F              smovf
  FFF43725  5861              movu.b  [r6], r1
  FFF43727  392801            bsr.w   sub_FFF4384F  ; XREF OUT: 0xFFF4384F:sub_FFF4384F
  FFF4372A  7EB6              pop     r6
  FFF4372C  04DDB7FF          bra.a   sub_FFF3EF09  ; XREF OUT: 0xFFF3EF09:sub_FFF3EF09
