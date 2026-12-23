; ============================================================================
; Function: sub_FFF59C5E
; Address:  0xFFF59C5E - 0xFFF59CC2 (size=100 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF56ECA (sub_FFF56E9A) [Code_Near_Call]
; ============================================================================

sub_FFF59C5E:
  ; XREF IN: 0xFFF56ECA(Code_Near_Call)
  FFF59C5E  6E68              pushm   r6-r8
  FFF59C60  EF37              mov.l   r3, r7
  FFF59C62  EF26              mov.l   r2, r6
  FFF59C64  FB223BF70000      mov.l   #byte_F73B, r2  ; XREF OUT: 0x0000F73B:byte_F73B
  FFF59C6A  FB3A5E01          mov.l   #15Eh, r3
  FFF59C6E  EF48              mov.l   r4, r8
  FFF59C70  7F8F              smovf
  FFF59C72  FB2299F80000      mov.l   #byte_F899, r2  ; XREF OUT: 0x0000F899:byte_F899
  FFF59C78  66E3              mov.l   #0Eh, r3
  FFF59C7A  EF61              mov.l   r6, r1
  FFF59C7C  7F8F              smovf
  FFF59C7E  FB22A7F80000      mov.l   #byte_F8A7, r2  ; XREF OUT: 0x0000F8A7:byte_F8A7
  FFF59C84  FB3A5E01          mov.l   #15Eh, r3
  FFF59C88  EF71              mov.l   r7, r1
  FFF59C8A  7F8F              smovf
  FFF59C8C  FB2205FA0000      mov.l   #byte_FA05, r2  ; XREF OUT: 0x0000FA05:byte_FA05
  FFF59C92  FB3A5E01          mov.l   #15Eh, r3
  FFF59C96  EF81              mov.l   r8, r1
  FFF59C98  7F8F              smovf
  FFF59C9A  FB220CD00000      mov.l   #byte_D00C, r2  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59CA0  A901              mov.l   arg_0[sp], r1
  FFF59CA2  754332            mov.l   #32h, r3 ; '2'
  FFF59CA5  7F8F              smovf
  FFF59CA7  FB222DF70000      mov.l   #byte_F72D, r2  ; XREF OUT: 0x0000F72D:byte_F72D
  FFF59CAD  A909              mov.l   arg_4[sp], r1
  FFF59CAF  6673              mov.l   #7, r3
  FFF59CB1  7F8F              smovf
  FFF59CB3  FB2234F70000      mov.l   #byte_F734, r2  ; XREF OUT: 0x0000F734:byte_F734
  FFF59CB9  A981              mov.l   arg_8[sp], r1
  FFF59CBB  6673              mov.l   #7, r3
  FFF59CBD  7F8F              smovf
  FFF59CBF  3F6803            rtsd    #0Ch, r6-r8
