; ============================================================================
; Function: sub_FFF24930
; Address:  0xFFF24930 - 0xFFF24955 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24734 (sub_FFF246FB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1CC1A (sub_FFF1CC1A) [Code_Near_Call]
;   -> 0xFFF24968 (sub_FFF24968) [Code_Near_Call]
; ============================================================================

sub_FFF24930:
  ; XREF IN: 0xFFF24734(Code_Near_Call)
  FFF24930  7100EC            add     #-14h, sp, sp
  FFF24933  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF24939  EF01              mov.l   sp, r1
  FFF2493B  F05B              bclr    #3, [r5].b
  FFF2493D  05DD82FF          bsr.a   sub_FFF1CC1A  ; XREF OUT: 0xFFF1CC1A:sub_FFF1CC1A
  FFF24941  3C810D            mov.b   #0Dh, 14h+var_3[sp]
  FFF24944  3C820A            mov.b   #0Ah, 14h+var_2[sp]
  FFF24947  EF02              mov.l   sp, r2
  FFF24949  754313            mov.l   #13h, r3
  FFF2494C  FB1AB803          mov.l   #3B8h, r1
  FFF24950  391800            bsr.w   sub_FFF24968  ; XREF OUT: 0xFFF24968:sub_FFF24968
  FFF24953  6705              rtsd    #5
