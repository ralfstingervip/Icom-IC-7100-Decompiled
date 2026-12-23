; ============================================================================
; Function: sub_FFF1C3DE
; Address:  0xFFF1C3DE - 0xFFF1C4F3 (size=277 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B986 (sub_FFF1B771) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF4EEB5 (sub_FFF4EEB5) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E32C: '   THGIRYPOC'
; ============================================================================

sub_FFF1C3DE:
  ; XREF IN: 0xFFF1B986(Code_Near_Call)
  FFF1C3DE  7100E8            add     #-18h, sp, sp
  FFF1C3E1  FBF2B7D50000      mov.l   #byte_D5B7, r15  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C3E7  58F5              movu.b  [r15], r5
  FFF1C3E9  6105              cmp     #0, r5
  FFF1C3EB  3B0601            bne.w   loc_FFF1C4F1  ; XREF OUT: 0xFFF1C4F1:loc_FFF1C4F1
  FFF1C3EE  058FFDFE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C3F2  6101              cmp     #0, r1
  FFF1C3F4  3BFD00            bne.w   loc_FFF1C4F1  ; XREF OUT: 0xFFF1C4F1:loc_FFF1C4F1
  FFF1C3F7  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C3FD  5845              movu.b  [r4], r5
  FFF1C3FF  6115              cmp     #1, r5
  FFF1C401  3BF000            bne.w   loc_FFF1C4F1  ; XREF OUT: 0xFFF1C4F1:loc_FFF1C4F1
  FFF1C404  EF01              mov.l   sp, r1
  FFF1C406  6602              mov.l   #0, r2
  FFF1C408  05AD2A03          bsr.a   sub_FFF4EEB5  ; XREF OUT: 0xFFF4EEB5:sub_FFF4EEB5
  FFF1C40C  FB222CE3F9FF      mov.l   #aThgirypoc, r2; "   THGIRYPOC"  ; XREF OUT: 0xFFF9E32C:aThgirypoc
  FFF1C412  EF01              mov.l   sp, r1
  FFF1C414  66C3              mov.l   #0Ch, r3
  FFF1C416  05E5F105          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1C41A  6101              cmp     #0, r1
  FFF1C41C  3BD500            bne.w   loc_FFF1C4F1  ; XREF OUT: 0xFFF1C4F1:loc_FFF1C4F1
  FFF1C41F  FB52B6B50000      mov.l   #byte_B5B6, r5  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1C425  C4500C            mov.b   [r5], 18h+var_C[sp]
  FFF1C428  C5500110          mov.b   1[r5], 18h+var_8[sp]
  FFF1C42C  C5500214          mov.b   2[r5], 18h+var_4[sp]
  FFF1C430  F5070C            btst    #7, 18h+var_C[sp].b
  FFF1C433  FCDB52            scgeu.l r5
  FFF1C436  EF54              mov.l   r5, r4
  FFF1C438  F5060C            btst    #6, 18h+var_C[sp].b
  FFF1C43B  FCDB52            scgeu.l r5
  FFF1C43E  7E05              not     r5
  FFF1C440  5354              and     r5, r4
  FFF1C442  F5050C            btst    #5, 18h+var_C[sp].b
  FFF1C445  FCDB52            scgeu.l r5
  FFF1C448  7E05              not     r5
  FFF1C44A  5354              and     r5, r4
  FFF1C44C  F50710            btst    #7, 18h+var_8[sp].b
  FFF1C44F  FCDB52            scgeu.l r5
  FFF1C452  7E05              not     r5
  FFF1C454  5354              and     r5, r4
  FFF1C456  F50610            btst    #6, 18h+var_8[sp].b
  FFF1C459  FCDB52            scgeu.l r5
  FFF1C45C  7E05              not     r5
  FFF1C45E  5354              and     r5, r4
  FFF1C460  F50510            btst    #5, 18h+var_8[sp].b
  FFF1C463  FCDB52            scgeu.l r5
  FFF1C466  7E05              not     r5
  FFF1C468  5354              and     r5, r4
  FFF1C46A  F50410            btst    #4, 18h+var_8[sp].b
  FFF1C46D  FCDB52            scgeu.l r5
  FFF1C470  5354              and     r5, r4
  FFF1C472  F50310            btst    #3, 18h+var_8[sp].b
  FFF1C475  FCDB52            scgeu.l r5
  FFF1C478  7E05              not     r5
  FFF1C47A  5354              and     r5, r4
  FFF1C47C  F50210            btst    #2, 18h+var_8[sp].b
  FFF1C47F  FCDB52            scgeu.l r5
  FFF1C482  7E05              not     r5
  FFF1C484  5354              and     r5, r4
  FFF1C486  F50110            btst    #1, 18h+var_8[sp].b
  FFF1C489  FCDB52            scgeu.l r5
  FFF1C48C  7E05              not     r5
  FFF1C48E  5354              and     r5, r4
  FFF1C490  F50010            btst    #0, 18h+var_8[sp].b
  FFF1C493  FCDB52            scgeu.l r5
  FFF1C496  5354              and     r5, r4
  FFF1C498  F50714            btst    #7, 18h+var_4[sp].b
  FFF1C49B  FCDB52            scgeu.l r5
  FFF1C49E  7E05              not     r5
  FFF1C4A0  5354              and     r5, r4
  FFF1C4A2  F50614            btst    #6, 18h+var_4[sp].b
  FFF1C4A5  FCDB52            scgeu.l r5
  FFF1C4A8  7E05              not     r5
  FFF1C4AA  5354              and     r5, r4
  FFF1C4AC  F50514            btst    #5, 18h+var_4[sp].b
  FFF1C4AF  FCDB52            scgeu.l r5
  FFF1C4B2  7E05              not     r5
  FFF1C4B4  5354              and     r5, r4
  FFF1C4B6  F50414            btst    #4, 18h+var_4[sp].b
  FFF1C4B9  FCDB52            scgeu.l r5
  FFF1C4BC  7E05              not     r5
  FFF1C4BE  5354              and     r5, r4
  FFF1C4C0  F50314            btst    #3, 18h+var_4[sp].b
  FFF1C4C3  FCDB52            scgeu.l r5
  FFF1C4C6  7E05              not     r5
  FFF1C4C8  5354              and     r5, r4
  FFF1C4CA  F50214            btst    #2, 18h+var_4[sp].b
  FFF1C4CD  FCDB52            scgeu.l r5
  FFF1C4D0  5354              and     r5, r4
  FFF1C4D2  F50114            btst    #1, 18h+var_4[sp].b
  FFF1C4D5  FCDB52            scgeu.l r5
  FFF1C4D8  7E05              not     r5
  FFF1C4DA  5354              and     r5, r4
  FFF1C4DC  F50014            btst    #0, 18h+var_4[sp].b
  FFF1C4DF  FCDB52            scgeu.l r5
  FFF1C4E2  7E05              not     r5
  FFF1C4E4  FC3354            tst     r5, r4
  FFF1C4E7  12                beq.s   loc_FFF1C4F1  ; XREF OUT: 0xFFF1C4F1:loc_FFF1C4F1
  FFF1C4E8  FBF2B7D50000      mov.l   #byte_D5B7, r15  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C4EE  F8F404            mov.b   #4, [r15]
loc_FFF1C4F1:
  ; XREF IN: 0xFFF1C3EB(Code_Near_Jump), 0xFFF1C3F4(Code_Near_Jump), 0xFFF1C401(Code_Near_Jump), 0xFFF1C41C(Code_Near_Jump), 0xFFF1C4E7(Code_Near_Jump)
  FFF1C4F1  6706              rtsd    #6
