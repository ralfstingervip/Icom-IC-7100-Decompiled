; ============================================================================
; Function: sub_FFF2A5A1
; Address:  0xFFF2A5A1 - 0xFFF2A632 (size=145 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C784 (sub_FFF1C774) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF299ED (sub_FFF299ED) [Code_Near_Call]
;   -> 0xFFF2B285 (sub_FFF2B285) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF29A8D (sub_FFF29A8D) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
; ============================================================================

sub_FFF2A5A1:
  ; XREF IN: 0xFFF1C784(Code_Near_Call)
  FFF2A5A1  6E68              pushm   r6-r8
  FFF2A5A3  6606              mov.l   #0, r6
  FFF2A5A5  FB721FAF0000      mov.l   #byte_AF1F, r7  ; XREF OUT: 0x0000AF1F:byte_AF1F
loc_FFF2A5AB:
  ; XREF IN: 0xFFF2A5CA(Code_Near_Jump)
  FFF2A5AB  EF62              mov.l   r6, r2
  FFF2A5AD  EF71              mov.l   r7, r1
  FFF2A5AF  053EF4FF          bsr.a   sub_FFF299ED  ; XREF OUT: 0xFFF299ED:sub_FFF299ED
  FFF2A5B3  716264            add     #64h, r6, r2 ; 'd'
  FFF2A5B6  6601              mov.l   #0, r1
  FFF2A5B8  5B22              movu.b  r2, r2
  FFF2A5BA  39CB0C            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2A5BD  754359            mov.l   #59h, r3 ; 'Y'
  FFF2A5C0  EF72              mov.l   r7, r2
  FFF2A5C2  6216              add     #1, r6
  FFF2A5C4  0589CFFE          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF2A5C8  6166              cmp     #6, r6
  FFF2A5CA  29E1              blt.b   loc_FFF2A5AB  ; XREF OUT: 0xFFF2A5AB:loc_FFF2A5AB
  FFF2A5CC  6606              mov.l   #0, r6
loc_FFF2A5CE:
  ; XREF IN: 0xFFF2A5ED(Code_Near_Jump)
  FFF2A5CE  EF62              mov.l   r6, r2
  FFF2A5D0  EF71              mov.l   r7, r1
  FFF2A5D2  05BBF4FF          bsr.a   sub_FFF29A8D  ; XREF OUT: 0xFFF29A8D:sub_FFF29A8D
  FFF2A5D6  71626A            add     #6Ah, r6, r2 ; 'j'
  FFF2A5D9  6601              mov.l   #0, r1
  FFF2A5DB  5B22              movu.b  r2, r2
  FFF2A5DD  39A80C            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2A5E0  754359            mov.l   #59h, r3 ; 'Y'
  FFF2A5E3  EF72              mov.l   r7, r2
  FFF2A5E5  6216              add     #1, r6
  FFF2A5E7  0566CFFE          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF2A5EB  6146              cmp     #4, r6
  FFF2A5ED  29E1              blt.b   loc_FFF2A5CE  ; XREF OUT: 0xFFF2A5CE:loc_FFF2A5CE
  FFF2A5EF  FB8282B90000      mov.l   #byte_B982, r8  ; XREF OUT: 0x0000B982:byte_B982
  FFF2A5F5  EF81              mov.l   r8, r1
  FFF2A5F7  754346            mov.l   #46h, r3 ; 'F'
  FFF2A5FA  7542FF            mov.l   #-1, r2
  FFF2A5FD  7F88              sstr.b
  FFF2A5FF  66A7              mov.l   #0Ah, r7
  FFF2A601  754663            mov.l   #63h, r6 ; 'c'
loc_FFF2A604:
  ; XREF IN: 0xFFF2A612(Code_Near_Jump)
  FFF2A604  6603              mov.l   #0, r3
  FFF2A606  EF81              mov.l   r8, r1
  FFF2A608  EF62              mov.l   r6, r2
  FFF2A60A  059604FF          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF2A60E  6216              add     #1, r6
  FFF2A610  6017              sub     #1, r7
  FFF2A612  21F2              bne.b   loc_FFF2A604  ; XREF OUT: 0xFFF2A604:loc_FFF2A604
  FFF2A614  FB12C8B90000      mov.l   #byte_B9C8, r1  ; XREF OUT: 0x0000B9C8:byte_B9C8
  FFF2A61A  754346            mov.l   #46h, r3 ; 'F'
  FFF2A61D  6602              mov.l   #0, r2
  FFF2A61F  7F88              sstr.b
  FFF2A621  FB120EBA0000      mov.l   #byte_BA0E, r1  ; XREF OUT: 0x0000BA0E:byte_BA0E
  FFF2A627  FB3A1301          mov.l   #113h, r3
  FFF2A62B  6602              mov.l   #0, r2
  FFF2A62D  7F88              sstr.b
  FFF2A62F  3F6803            rtsd    #0Ch, r6-r8
