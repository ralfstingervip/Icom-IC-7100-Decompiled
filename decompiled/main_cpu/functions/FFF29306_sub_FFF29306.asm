; ============================================================================
; Function: sub_FFF29306
; Address:  0xFFF29306 - 0xFFF29342 (size=60 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF29285 (sub_FFF2927C) [Code_Near_Call]
;   <- 0xFFF29358 (sub_FFF29342) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

sub_FFF29306:
  ; XREF IN: 0xFFF29285(Code_Near_Call), 0xFFF29358(Code_Near_Jump)
  FFF29306  6040              sub     #4, sp
  FFF29308  6604              mov.l   #0, r4
  FFF2930A  7341E1FB01        add     #1FBE1h, r4, r1
  FFF2930F  EF02              mov.l   sp, r2
  FFF29311  4341              sub     r4, r1
  FFF29313  6643              mov.l   #4, r3
  FFF29315  0599E2FE          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF29319  EF02              mov.l   sp, r2
  FFF2931B  FB121AAF0000      mov.l   #byte_AF1A, r1  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29321  6643              mov.l   #4, r3
  FFF29323  05D82205          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF29327  6101              cmp     #0, r1
  FFF29329  2017              beq.b   loc_FFF29340  ; XREF OUT: 0xFFF29340:loc_FFF29340
  FFF2932B  6605              mov.l   #0, r5
  FFF2932D  7351E1FB01        add     #1FBE1h, r5, r1
  FFF29332  FB221AAF0000      mov.l   #byte_AF1A, r2  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29338  4351              sub     r5, r1
  FFF2933A  6643              mov.l   #4, r3
  FFF2933C  0511E2FE          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF29340:
  ; XREF IN: 0xFFF29329(Code_Near_Jump)
  FFF29340  6701              rtsd    #1
