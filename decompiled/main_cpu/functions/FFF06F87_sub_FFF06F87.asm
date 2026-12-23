; ============================================================================
; Function: sub_FFF06F87
; Address:  0xFFF06F87 - 0xFFF07097 (size=272 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1CE22 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF1D2C7 (sub_FFF1CF3E) [Code_Near_Call]
;   <- 0xFFF28CFB (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28EEE (sub_FFF28ED0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0BA9F (sub_FFF0BA9F) [Code_Near_Call]
;   -> 0xFFF070F8 (sub_FFF070F8) [Code_Near_Call]
;   -> 0xFFF07097 (sub_FFF07097) [Code_Near_Call]
; ============================================================================

sub_FFF06F87:
  ; XREF IN: 0xFFF1CE22(Code_Near_Call), 0xFFF1D2C7(Code_Near_Call), 0xFFF28CFB(Code_Near_Call), 0xFFF28EEE(Code_Near_Call)
  FFF06F87  7EA6              push.l  r6
  FFF06F89  7FB8              clrpsw  i
loc_FFF06F8B:
  ; XREF IN: 0xFFF06F90(Code_Near_Jump)
  FFF06F8B  FD6A05            mvfc    psw, r5
  FFF06F8E  7D05              btst    #10h, r5
  FFF06F90  21FB              bne.b   loc_FFF06F8B  ; XREF OUT: 0xFFF06F8B:loc_FFF06F8B
  FFF06F92  FB6E007008        mov.l   #ICU_IR_BASE, r6  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF06F97  F26F1B02          bclr    #7, 21Bh[r6].b
  FFF06F9B  F26E1B02          bclr    #6, 21Bh[r6].b
  FFF06F9F  7FA8              setpsw  i
  FFF06FA1  FB323B8A0000      mov.l   #byte_8A3B, r3  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF06FA7  F436              btst    #6, [r3].b
  FFF06FA9  11                beq.s   loc_FFF06FB2  ; XREF OUT: 0xFFF06FB2:loc_FFF06FB2
  FFF06FAA  F03E              bclr    #6, [r3].b
  FFF06FAC  39F34A            bsr.w   sub_FFF0BA9F  ; XREF OUT: 0xFFF0BA9F:sub_FFF0BA9F
  FFF06FAF  38D200            bra.w   loc_FFF07081  ; XREF OUT: 0xFFF07081:loc_FFF07081
loc_FFF06FB2:
  ; XREF IN: 0xFFF06FA9(Code_Near_Jump)
  FFF06FB2  F435              btst    #5, [r3].b
  FFF06FB4  FCDB52            scgeu.l r5
  FFF06FB7  3BCA00            bne.w   loc_FFF07081  ; XREF OUT: 0xFFF07081:loc_FFF07081
  FFF06FBA  FBF23F8A0000      mov.l   #byte_8A3F, r15  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF06FC0  58F2              movu.b  [r15], r2
  FFF06FC2  6102              cmp     #0, r2
  FFF06FC4  2013              beq.b   loc_FFF06FD7  ; XREF OUT: 0xFFF06FD7:loc_FFF06FD7
  FFF06FC6  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF06FCC  5851              movu.b  [r5], r1
  FFF06FCE  755132            cmp     #32h, r1 ; '2'
  FFF06FD1  2306              bltu.b  loc_FFF06FD7  ; XREF OUT: 0xFFF06FD7:loc_FFF06FD7
  FFF06FD3  6602              mov.l   #0, r2
  FFF06FD5  C3F2              mov.b   r2, [r15]
loc_FFF06FD7:
  ; XREF IN: 0xFFF06FC4(Code_Near_Jump), 0xFFF06FD1(Code_Near_Jump)
  FFF06FD7  6102              cmp     #0, r2
  FFF06FD9  3BA800            bne.w   loc_FFF07081  ; XREF OUT: 0xFFF07081:loc_FFF07081
  FFF06FDC  FB223E8A0000      mov.l   #byte_8A3E, r2  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF06FE2  5825              movu.b  [r2], r5
  FFF06FE4  FD78C5E000        tst     #0E0h, r5
  FFF06FE9  210C              bne.b   loc_FFF06FF5  ; XREF OUT: 0xFFF06FF5:loc_FFF06FF5
  FFF06FEB  FB523D8A0000      mov.l   #byte_8A3D, r5  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF06FF1  F455              btst    #5, [r5].b
  FFF06FF3  202A              beq.b   loc_FFF0701D  ; XREF OUT: 0xFFF0701D:loc_FFF0701D
loc_FFF06FF5:
  ; XREF IN: 0xFFF06FE9(Code_Near_Jump)
  FFF06FF5  F434              btst    #4, [r3].b
  FFF06FF7  FCDB52            scgeu.l r5
  FFF06FFA  2123              bne.b   loc_FFF0701D  ; XREF OUT: 0xFFF0701D:loc_FFF0701D
  FFF06FFC  F433              btst    #3, [r3].b
  FFF06FFE  FCDB52            scgeu.l r5
  FFF07001  211C              bne.b   loc_FFF0701D  ; XREF OUT: 0xFFF0701D:loc_FFF0701D
  FFF07003  FB22388A0000      mov.l   #byte_8A38, r2  ; XREF OUT: 0x00008A38:byte_8A38
  FFF07009  5825              movu.b  [r2], r5
  FFF0700B  F032              bset    #2, [r3].b
  FFF0700D  FB12418A0000      mov.l   #byte_8A41, r1  ; XREF OUT: 0x00008A41:byte_8A41
  FFF07013  6105              cmp     #0, r5
  FFF07015  1D                bne.s   loc_FFF0701A  ; XREF OUT: 0xFFF0701A:loc_FFF0701A
  FFF07016  F81414            mov.b   #14h, [r1]
  FFF07019  0C                bra.s   loc_FFF0701D  ; XREF OUT: 0xFFF0701D:loc_FFF0701D
loc_FFF0701A:
  ; XREF IN: 0xFFF07015(Code_Near_Jump)
  FFF0701A  F81405            mov.b   #5, [r1]
loc_FFF0701D:
  ; XREF IN: 0xFFF06FF3(Code_Near_Jump), 0xFFF06FFA(Code_Near_Jump), 0xFFF07001(Code_Near_Jump), 0xFFF07019(Code_Near_Jump)
  FFF0701D  F56042            btst    #0, 42h[r6].b
  FFF07020  FCDB52            scgeu.l r5
  FFF07023  EF51              mov.l   r5, r1
  FFF07025  FB52BE8A0000      mov.l   #byte_8ABE, r5  ; XREF OUT: 0x00008ABE:byte_8ABE
  FFF0702B  F457              btst    #7, [r5].b
  FFF0702D  FCDB52            scgeu.l r5
  FFF07030  5715              or      r1, r5
  FFF07032  214C              bne.b   loc_FFF0707E  ; XREF OUT: 0xFFF0707E:loc_FFF0707E
  FFF07034  F430              btst    #0, [r3].b
  FFF07036  FCDB52            scgeu.l r5
  FFF07039  18                bne.s   loc_FFF07041  ; XREF OUT: 0xFFF07041:loc_FFF07041
  FFF0703A  F431              btst    #1, [r3].b
  FFF0703C  FCDB52            scgeu.l r5
  FFF0703F  203F              beq.b   loc_FFF0707E  ; XREF OUT: 0xFFF0707E:loc_FFF0707E
loc_FFF07041:
  ; XREF IN: 0xFFF07039(Code_Near_Jump)
  FFF07041  F430              btst    #0, [r3].b
  FFF07043  FCDB52            scgeu.l r5
  FFF07046  2131              bne.b   loc_FFF07077  ; XREF OUT: 0xFFF07077:loc_FFF07077
  FFF07048  FB2216DA0000      mov.l   #byte_DA16, r2  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF0704E  B12A              movu.b  5[r2], r2
  FFF07050  FB12418A0000      mov.l   #byte_8A41, r1  ; XREF OUT: 0x00008A41:byte_8A41
  FFF07056  4412              cmp     [r1], r2
  FFF07058  291F              blt.b   loc_FFF07077  ; XREF OUT: 0xFFF07077:loc_FFF07077
  FFF0705A  F039              bclr    #1, [r3].b
  FFF0705C  F030              bset    #0, [r3].b
  FFF0705E  F437              btst    #7, [r3].b
  FFF07060  FCDB52            scgeu.l r5
  FFF07063  2114              bne.b   loc_FFF07077  ; XREF OUT: 0xFFF07077:loc_FFF07077
  FFF07065  7FB8              clrpsw  i
loc_FFF07067:
  ; XREF IN: 0xFFF0706C(Code_Near_Jump)
  FFF07067  FD6A05            mvfc    psw, r5
  FFF0706A  7D05              btst    #10h, r5
  FFF0706C  21FB              bne.b   loc_FFF07067  ; XREF OUT: 0xFFF07067:loc_FFF07067
  FFF0706E  F16842            bclr    #0, 42h[r6].b
  FFF07071  F2620802          bset    #2, 208h[r6].b
  FFF07075  7FA8              setpsw  i
loc_FFF07077:
  ; XREF IN: 0xFFF07046(Code_Near_Jump), 0xFFF07058(Code_Near_Jump), 0xFFF07063(Code_Near_Jump)
  FFF07077  F430              btst    #0, [r3].b
  FFF07079  10                beq.s   loc_FFF07081  ; XREF OUT: 0xFFF07081:loc_FFF07081
  FFF0707A  397E00            bsr.w   sub_FFF070F8  ; XREF OUT: 0xFFF070F8:sub_FFF070F8
  FFF0707D  0C                bra.s   loc_FFF07081  ; XREF OUT: 0xFFF07081:loc_FFF07081
loc_FFF0707E:
  ; XREF IN: 0xFFF07032(Code_Near_Jump), 0xFFF0703F(Code_Near_Jump)
  FFF0707E  391900            bsr.w   sub_FFF07097  ; XREF OUT: 0xFFF07097:sub_FFF07097
loc_FFF07081:
  ; XREF IN: 0xFFF06FAF(Code_Near_Jump), 0xFFF06FB7(Code_Near_Jump), 0xFFF06FD9(Code_Near_Jump), 0xFFF07079(Code_Near_Jump), 0xFFF0707D(Code_Near_Jump)
  FFF07081  7FB8              clrpsw  i
loc_FFF07083:
  ; XREF IN: 0xFFF07088(Code_Near_Jump)
  FFF07083  FD6A05            mvfc    psw, r5
  FFF07086  7D05              btst    #10h, r5
  FFF07088  21FB              bne.b   loc_FFF07083  ; XREF OUT: 0xFFF07083:loc_FFF07083
  FFF0708A  F2671B02          bset    #7, 21Bh[r6].b
  FFF0708E  F2661B02          bset    #6, 21Bh[r6].b
  FFF07092  7FA8              setpsw  i
  FFF07094  3F6601            rtsd    #4, r6-r6
