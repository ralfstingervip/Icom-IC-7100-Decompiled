; ============================================================================
; Function: sub_FFF5285B
; Address:  0xFFF5285B - 0xFFF52934 (size=217 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5032F (sub_FFF50320) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05B8D (sub_FFF05B8D) [Code_Near_Call]
; ============================================================================

sub_FFF5285B:
  ; XREF IN: 0xFFF5032F(Code_Near_Call)
  FFF5285B  7EA6              push.l  r6
  FFF5285D  6040              sub     #4, sp
  FFF5285F  6605              mov.l   #0, r5
  FFF52861  FB426C0F0000      mov.l   #byte_F6C, r4  ; XREF OUT: 0x00000F6C:byte_F6C
  FFF52867  E345              mov.l   r5, [r4]
  FFF52869  FBF2EC0E0000      mov.l   #byte_EEC, r15  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF5286F  FB425EEB0000      mov.l   #byte_EB5E, r4  ; XREF OUT: 0x0000EB5E:byte_EB5E
  FFF52875  FB6E708208        mov.l   #SCI6_BASE, r6  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF5287A  C7F50C            mov.b   r5, 0Ch[r15]
  FFF5287D  F8F2700F0000      mov.l   #byte_F70, [r15]  ; XREF OUT: 0x00000F70:byte_F70
  FFF52883  F9F2016C0F0000    mov.l   #byte_F6C, 4[r15]  ; XREF OUT: 0x00000F6C:byte_F6C
  FFF5288A  F9F60202          mov.l   #2, 8[r15]
  FFF5288E  C7F519            mov.b   r5, 19h[r15]
  FFF52891  E7F504            mov.l   r5, 10h[r15]
  FFF52894  E7F505            mov.l   r5, 14h[r15]
  FFF52897  C7F518            mov.b   r5, 18h[r15]
  FFF5289A  F9F41C03          mov.b   #3, 1Ch[r15]
  FFF5289E  F84500            mov.w   #0, [r4]
  FFF528A1  3C6200            mov.b   #0, 2[r6]
  FFF528A4  59F21C            movu.b  1Ch[r15], r2
  FFF528A7  6613              mov.l   #1, r3
  FFF528A9  6661              mov.l   #6, r1
  FFF528AB  05E232FB          bsr.a   sub_FFF05B8D  ; XREF OUT: 0xFFF05B8D:sub_FFF05B8D
  FFF528AF  FD6A03            mvfc    psw, r3
  FFF528B2  6604              mov.l   #0, r4
  FFF528B4  7D03              btst    #10h, r3
  FFF528B6  13                beq.s   loc_FFF528B9  ; XREF OUT: 0xFFF528B9:loc_FFF528B9
  FFF528B7  6614              mov.l   #1, r4
loc_FFF528B9:
  ; XREF IN: 0xFFF528B6(Code_Near_Jump)
  FFF528B9  C304              mov.b   r4, 4+var_4[sp]
  FFF528BB  7FB8              clrpsw  i
loc_FFF528BD:
  ; XREF IN: 0xFFF528C2(Code_Near_Jump)
  FFF528BD  FD6A05            mvfc    psw, r5
  FFF528C0  7D05              btst    #10h, r5
  FFF528C2  21FB              bne.b   loc_FFF528BD  ; XREF OUT: 0xFFF528BD:loc_FFF528BD
  FFF528C4  B165              movu.b  4[r6], r5
  FFF528C6  FD74C538          tst     #38h, r5 ; '8'
  FFF528CA  2012              beq.b   loc_FFF528DC  ; XREF OUT: 0xFFF528DC:loc_FFF528DC
  FFF528CC  B165              movu.b  4[r6], r5
  FFF528CE  7625C700          and     #0C7h, r5
  FFF528D2  8165              mov.b   r5, 4[r6]
loc_FFF528D4:
  ; XREF IN: 0xFFF528DA(Code_Near_Jump)
  FFF528D4  B165              movu.b  4[r6], r5
  FFF528D6  FD74C538          tst     #38h, r5 ; '8'
  FFF528DA  21FA              bne.b   loc_FFF528D4  ; XREF OUT: 0xFFF528D4:loc_FFF528D4
loc_FFF528DC:
  ; XREF IN: 0xFFF528CA(Code_Near_Jump)
  FFF528DC  5805              movu.b  4+var_4[sp], r5
  FFF528DE  6105              cmp     #0, r5
  FFF528E0  13                beq.s   loc_FFF528E3  ; XREF OUT: 0xFFF528E3:loc_FFF528E3
  FFF528E1  7FA8              setpsw  i
loc_FFF528E3:
  ; XREF IN: 0xFFF528E0(Code_Near_Jump)
  FFF528E3  FB5E00C008        mov.l   #PORT0_DDR, r5  ; XREF OUT: 0x0008C000:PORT0_DDR
  FFF528E8  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF528ED  3C66F2            mov.b   #-0Eh, 6[r6]
  FFF528F0  3C6710            mov.b   #10h, 7[r6]
  FFF528F3  F15160            bset    #1, 60h[r5].b
  FFF528F6  3C6230            mov.b   #30h, 2[r6] ; '0'
  FFF528F9  5A358603          movu.b  386h[r3], r5
  FFF528FD  7542F8            mov.l   #-8, r2
  FFF52900  5325              and     r2, r5
  FFF52902  6535              or      #3, r5
  FFF52904  CB358603          mov.b   r5, 386h[r3]
  FFF52908  5A358603          movu.b  386h[r3], r5
  FFF5290C  FB122C0F0000      mov.l   #byte_F2C, r1  ; XREF OUT: 0x00000F2C:byte_F2C
  FFF52912  5325              and     r2, r5
  FFF52914  6535              or      #3, r5
  FFF52916  CB358603          mov.b   r5, 386h[r3]
  FFF5291A  5A358603          movu.b  386h[r3], r5
  FFF5291E  5325              and     r2, r5
  FFF52920  6535              or      #3, r5
  FFF52922  CB358603          mov.b   r5, 386h[r3]
  FFF52926  FB22EC0E0000      mov.l   #byte_EEC, r2  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF5292C  754320            mov.l   #20h, r3 ; ' '
  FFF5292F  7F8F              smovf
  FFF52931  3F6602            rtsd    #8, r6-r6
