; ============================================================================
; Function: sub_FFF5044E
; Address:  0xFFF5044E - 0xFFF504F8 (size=170 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF504FB (sub_FFF504F8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F3A3 (sub_FFF4F3A3) [Code_Near_Call]
; ============================================================================

sub_FFF5044E:
  ; XREF IN: 0xFFF504FB(Code_Near_Call)
  FFF5044E  6E69              pushm   r6-r9
  FFF50450  FB621AE90000      mov.l   #byte_E91A, r6  ; XREF OUT: 0x0000E91A:byte_E91A
  FFF50456  FB922EE90000      mov.l   #byte_E92E, r9  ; XREF OUT: 0x0000E92E:byte_E92E
  FFF5045C  FB822AE90000      mov.l   #byte_E92A, r8  ; XREF OUT: 0x0000E92A:byte_E92A
  FFF50462  FB727BE90000      mov.l   #byte_E97B, r7  ; XREF OUT: 0x0000E97B:byte_E97B
  FFF50468  FBF22BE90000      mov.l   #byte_E92B, r15  ; XREF OUT: 0x0000E92B:byte_E92B
loc_FFF5046E:
  ; XREF IN: 0xFFF504DE(Code_Near_Jump), 0xFFF504F2(Code_Near_Jump)
  FFF5046E  5894              movu.b  [r9], r4
  FFF50470  FBE2B80D0000      mov.l   #byte_DB8, r14  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF50476  0685E401          cmp     4[r14].l, r4
  FFF5047A  207B              beq.b   loc_FFF504F5  ; XREF OUT: 0xFFF504F5:loc_FFF504F5
  FFF5047C  FB52C00D0000      mov.l   #byte_DC0, r5  ; XREF OUT: 0x00000DC0:byte_DC0
  FFF50482  FEC453            movu.b  [r4, r5], r3
  FFF50485  6214              add     #1, r4
  FFF50487  C394              mov.b   r4, [r9]
  FFF50489  5B44              movu.b  r4, r4
  FFF5048B  7554C7            cmp     #-39h, r4
  FFF5048E  2B05              ble.b   loc_FFF50493  ; XREF OUT: 0xFFF50493:loc_FFF50493
  FFF50490  F89400            mov.b   #0, [r9]
loc_FFF50493:
  ; XREF IN: 0xFFF5048E(Code_Near_Jump)
  FFF50493  5882              movu.b  [r8], r2
  FFF50495  755210            cmp     #10h, r2
  FFF50498  2809              bge.b   loc_FFF504A1  ; XREF OUT: 0xFFF504A1:loc_FFF504A1
  FFF5049A  FE0263            mov.b   r3, [r2, r6]
  FFF5049D  6212              add     #1, r2
  FFF5049F  C382              mov.b   r2, [r8]
loc_FFF504A1:
  ; XREF IN: 0xFFF50498(Code_Near_Jump)
  FFF504A1  7553FE            cmp     #-2, r3
  FFF504A4  2110              bne.b   loc_FFF504B4  ; XREF OUT: 0xFFF504B4:loc_FFF504B4
  FFF504A6  FB522FE90000      mov.l   #byte_E92F, r5  ; XREF OUT: 0x0000E92F:byte_E92F
  FFF504AC  F854FE            mov.b   #-2, [r5]
  FFF504AF  F87401            mov.b   #1, [r7]
  FFF504B2  2E28              bra.b   loc_FFF504DA  ; XREF OUT: 0xFFF504DA:loc_FFF504DA
loc_FFF504B4:
  ; XREF IN: 0xFFF504A4(Code_Near_Jump)
  FFF504B4  FB422FE90000      mov.l   #byte_E92F, r4  ; XREF OUT: 0x0000E92F:byte_E92F
  FFF504BA  5845              movu.b  [r4], r5
  FFF504BC  7555FE            cmp     #-2, r5
  FFF504BF  2116              bne.b   loc_FFF504D5  ; XREF OUT: 0xFFF504D5:loc_FFF504D5
  FFF504C1  7553FD            cmp     #-3, r3
  FFF504C4  2011              beq.b   loc_FFF504D5  ; XREF OUT: 0xFFF504D5:loc_FFF504D5
  FFF504C6  5875              movu.b  [r7], r5
  FFF504C8  FE0543            mov.b   r3, [r5, r4]
  FFF504CB  6215              add     #1, r5
  FFF504CD  C375              mov.b   r5, [r7]
  FFF504CF  5B55              movu.b  r5, r5
  FFF504D1  6145              cmp     #4, r5
  FFF504D3  2B07              ble.b   loc_FFF504DA  ; XREF OUT: 0xFFF504DA:loc_FFF504DA
loc_FFF504D5:
  ; XREF IN: 0xFFF504BF(Code_Near_Jump), 0xFFF504C4(Code_Near_Jump)
  FFF504D5  F84400            mov.b   #0, [r4]
  FFF504D8  C3F2              mov.b   r2, [r15]
loc_FFF504DA:
  ; XREF IN: 0xFFF504B2(Code_Near_Jump), 0xFFF504D3(Code_Near_Jump)
  FFF504DA  58F2              movu.b  [r15], r2
  FFF504DC  6102              cmp     #0, r2
  FFF504DE  2090              beq.b   loc_FFF5046E  ; XREF OUT: 0xFFF5046E:loc_FFF5046E
  FFF504E0  EF61              mov.l   r6, r1
  FFF504E2  05C1EEFF          bsr.a   sub_FFF4F3A3  ; XREF OUT: 0xFFF4F3A3:sub_FFF4F3A3
  FFF504E6  6605              mov.l   #0, r5
  FFF504E8  FBF22BE90000      mov.l   #byte_E92B, r15  ; XREF OUT: 0x0000E92B:byte_E92B
  FFF504EE  C3F5              mov.b   r5, [r15]
  FFF504F0  C385              mov.b   r5, [r8]
  FFF504F2  387CFF            bra.w   loc_FFF5046E  ; XREF OUT: 0xFFF5046E:loc_FFF5046E
loc_FFF504F5:
  ; XREF IN: 0xFFF5047A(Code_Near_Jump)
  FFF504F5  3F6904            rtsd    #10h, r6-r9
