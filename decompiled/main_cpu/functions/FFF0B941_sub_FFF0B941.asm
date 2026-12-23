; ============================================================================
; Function: sub_FFF0B941
; Address:  0xFFF0B941 - 0xFFF0B961 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0ACB0 (sub_FFF0AC98) [Code_Near_Call]
;   <- 0xFFF0B989 (sub_FFF0B961) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4E3C5 (sub_FFF4E3C5) [Code_Near_Call]
; ============================================================================

sub_FFF0B941:
  ; XREF IN: 0xFFF0ACB0(Code_Near_Call), 0xFFF0B989(Code_Near_Call)
  FFF0B941  7EA6              push.l  r6
  FFF0B943  EF16              mov.l   r1, r6
  FFF0B945  05802A04          bsr.a   sub_FFF4E3C5  ; XREF OUT: 0xFFF4E3C5:sub_FFF4E3C5
  FFF0B949  FB4217D60000      mov.l   #byte_D617, r4  ; XREF OUT: 0x0000D617:byte_D617
  FFF0B94F  C341              mov.b   r1, [r4]
  FFF0B951  C361              mov.b   r1, [r6]
  FFF0B953  FB523E8A0000      mov.l   #byte_8A3E, r5  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF0B959  716101            add     #1, r6, r1
  FFF0B95C  F05D              bclr    #5, [r5].b
  FFF0B95E  3F6601            rtsd    #4, r6-r6
