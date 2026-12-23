; ============================================================================
; Function: sub_FFF545C5
; Address:  0xFFF545C5 - 0xFFF54641 (size=124 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4300A (sub_FFF42FFB) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF54641 (sub_FFF54641) [Code_Near_Call]
;   -> 0xFFF54755 (sub_FFF54755) [Code_Near_Call]
;   -> 0xFFF54998 (sub_FFF54998) [Code_Near_Call]
;   -> 0xFFF5484A (sub_FFF5484A) [Code_Near_Call]
; ============================================================================

sub_FFF545C5:
  ; XREF IN: 0xFFF4300A(Code_Near_Call)
  FFF545C5  6E68              pushm   r6-r8
  FFF545C7  6040              sub     #4, sp
  FFF545C9  FB627C0F0000      mov.l   #byte_F7C, r6  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF545CF  6607              mov.l   #0, r7
loc_FFF545D1:
  ; XREF IN: 0xFFF5463C(Code_Near_Jump)
  FFF545D1  052617FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF545D5  F467              btst    #7, [r6].b
  FFF545D7  FCFC02            bmgeu   #7, [sp].b
  FFF545DA  F06F              bclr    #7, [r6].b
  FFF545DC  F466              btst    #6, [r6].b
  FFF545DE  FCF802            bmgeu   #6, [sp].b
  FFF545E1  F06E              bclr    #6, [r6].b
  FFF545E3  F465              btst    #5, [r6].b
  FFF545E5  FCF402            bmgeu   #5, [sp].b
  FFF545E8  F06D              bclr    #5, [r6].b
  FFF545EA  F462              btst    #2, [r6].b
  FFF545EC  FCF002            bmgeu   #4, [sp].b
  FFF545EF  F06A              bclr    #2, [r6].b
  FFF545F1  394508            bsr.w   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF545F4  EF18              mov.l   r1, r8
  FFF545F6  051E17FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF545FA  F407              btst    #7, [sp].b
  FFF545FC  2013              beq.b   loc_FFF5460F  ; XREF OUT: 0xFFF5460F:loc_FFF5460F
  FFF545FE  F00F              bclr    #7, [sp].b
  FFF54600  F463              btst    #3, [r6].b
  FFF54602  FCDB52            scgeu.l r5
  FFF54605  13                beq.s   loc_FFF54608  ; XREF OUT: 0xFFF54608:loc_FFF54608
  FFF54606  F06B              bclr    #3, [r6].b
loc_FFF54608:
  ; XREF IN: 0xFFF54605(Code_Near_Jump)
  FFF54608  EF81              mov.l   r8, r1
  FFF5460A  393700            bsr.w   sub_FFF54641  ; XREF OUT: 0xFFF54641:sub_FFF54641
  FFF5460D  EF17              mov.l   r1, r7
loc_FFF5460F:
  ; XREF IN: 0xFFF545FC(Code_Near_Jump)
  FFF5460F  F406              btst    #6, [sp].b
  FFF54611  2013              beq.b   loc_FFF54624  ; XREF OUT: 0xFFF54624:loc_FFF54624
  FFF54613  F00E              bclr    #6, [sp].b
  FFF54615  F463              btst    #3, [r6].b
  FFF54617  FCDB52            scgeu.l r5
  FFF5461A  13                beq.s   loc_FFF5461D  ; XREF OUT: 0xFFF5461D:loc_FFF5461D
  FFF5461B  F06B              bclr    #3, [r6].b
loc_FFF5461D:
  ; XREF IN: 0xFFF5461A(Code_Near_Jump)
  FFF5461D  EF81              mov.l   r8, r1
  FFF5461F  393601            bsr.w   sub_FFF54755  ; XREF OUT: 0xFFF54755:sub_FFF54755
  FFF54622  EF17              mov.l   r1, r7
loc_FFF54624:
  ; XREF IN: 0xFFF54611(Code_Near_Jump)
  FFF54624  F405              btst    #5, [sp].b
  FFF54626  12                beq.s   loc_FFF54630  ; XREF OUT: 0xFFF54630:loc_FFF54630
  FFF54627  EF81              mov.l   r8, r1
  FFF54629  396F03            bsr.w   sub_FFF54998  ; XREF OUT: 0xFFF54998:sub_FFF54998
  FFF5462C  F06C              bclr    #4, [r6].b
  FFF5462E  F00D              bclr    #5, [sp].b
loc_FFF54630:
  ; XREF IN: 0xFFF54626(Code_Near_Jump)
  FFF54630  F404              btst    #4, [sp].b
  FFF54632  10                beq.s   loc_FFF5463A  ; XREF OUT: 0xFFF5463A:loc_FFF5463A
  FFF54633  EF81              mov.l   r8, r1
  FFF54635  391502            bsr.w   sub_FFF5484A  ; XREF OUT: 0xFFF5484A:sub_FFF5484A
  FFF54638  F00C              bclr    #4, [sp].b
loc_FFF5463A:
  ; XREF IN: 0xFFF54632(Code_Near_Jump)
  FFF5463A  6107              cmp     #0, r7
  FFF5463C  2195              bne.b   loc_FFF545D1  ; XREF OUT: 0xFFF545D1:loc_FFF545D1
  FFF5463E  3F6804            rtsd    #10h, r6-r8
