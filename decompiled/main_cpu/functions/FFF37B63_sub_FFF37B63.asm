; ============================================================================
; Function: sub_FFF37B63
; Address:  0xFFF37B63 - 0xFFF37B72 (size=101 bytes, chunks=3)
; Callers (6):
;   <- 0xFFF557DD (sub_FFF557AE) [Code_Near_Jump]
;   <- 0xFFF55801 (sub_FFF557AE) [Code_Near_Jump]
;   <- 0xFFF5580F (sub_FFF557AE) [Code_Near_Jump]
;   <- 0xFFF55823 (sub_FFF557AE) [Code_Near_Jump]
;   <- 0xFFF55836 (sub_FFF557AE) [Code_Near_Jump]
;   <- 0xFFF5583A (sub_FFF557AE) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37B63..0xFFF37B72 ---
sub_FFF37B63:
  ; XREF IN: 0xFFF7FF38(Data_Offset)
  FFF37B63  FB4238B6F9FF      mov.l   #unk_FFF9B638, r4  ; XREF OUT: 0xFFF9B638:unk_FFF9B638
  FFF37B69  5B15              movu.b  r1, r5
  FFF37B6B  FEC541            movu.b  [r5, r4], r1
  FFF37B6E  04EFDB01          bra.a   loc_FFF5575D  ; XREF OUT: 0xFFF5575D:loc_FFF5575D
; --- Chunk 0xFFF5575D..0xFFF557AE ---
loc_FFF5575D:
  ; XREF IN: 0xFFF37B6E(Code_Near_Jump)
  FFF5575D  6E68              pushm   r6-r8
  FFF5575F  6080              sub     #8, sp
  FFF55761  EF18              mov.l   r1, r8
  FFF55763  393801            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55766  FB221AF20000      mov.l   #byte_F21A, r2  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF5576C  FB6290D3F8FF      mov.l   #unk_FFF8D390, r6  ; XREF OUT: 0xFFF8D390:unk_FFF8D390
  FFF55772  6C11              shll    #1, r1
  FFF55774  5824              movu.b  [r2], r4
  FFF55776  4B16              add     r1, r6
  FFF55778  6617              mov.l   #1, r7
  FFF5577A  D060              mov.w   [r6], 14h+var_14[sp]
  FFF5577C  6114              cmp     #1, r4
  FFF5577E  11                beq.s   loc_FFF55787  ; XREF OUT: 0xFFF55787:loc_FFF55787
  FFF5577F  6124              cmp     #2, r4
  FFF55781  16                beq.s   loc_FFF55787  ; XREF OUT: 0xFFF55787:loc_FFF55787
  FFF55782  F10601            bset    #6, 14h+var_13[sp].b
  FFF55785  2E12              bra.b   loc_FFF55797  ; XREF OUT: 0xFFF55797:loc_FFF55797
loc_FFF55787:
  ; XREF IN: 0xFFF5577E(Code_Near_Jump), 0xFFF55781(Code_Near_Jump)
  FFF55787  F90902FFFF        mov.w   #-1, 14h+var_10[sp]
  FFF5578C  F10E05            bclr    #6, 14h+var_F[sp].b
  FFF5578F  5C03              movu.w  14h+var_14[sp], r3
  FFF55791  06D50302          or      14h+var_10[sp].uw, r3
  FFF55795  D303              mov.w   r3, 14h+var_14[sp]
loc_FFF55797:
  ; XREF IN: 0xFFF55785(Code_Near_Jump)
  FFF55797  5B88              movu.b  r8, r8
  FFF55799  7185CB            add     #-35h, r8, r5
  FFF5579C  6195              cmp     #9, r5
  FFF5579E  2505              bleu.b  loc_FFF557A3  ; XREF OUT: 0xFFF557A3:loc_FFF557A3
  FFF557A0  38A300            bra.w   loc_FFF55843  ; XREF OUT: 0xFFF55843:loc_FFF55843
loc_FFF557A3:
  ; XREF IN: 0xFFF5579E(Code_Near_Jump)
  FFF557A3  FBE29CFBF9FF      mov.l   #unk_FFF9FB9C, r14  ; XREF OUT: 0xFFF9FB9C:unk_FFF9FB9C
  FFF557A9  FE55EE            mov.w   [r5, r14], r14
  FFF557AC  7F4E              bra.l   r14
; --- Chunk 0xFFF55843..0xFFF55848 ---
loc_FFF55843:
  ; XREF IN: 0xFFF557A0(Code_Near_Jump), 0xFFF557DD(Code_Near_Jump), 0xFFF55801(Code_Near_Jump), 0xFFF5580F(Code_Near_Jump), 0xFFF55823(Code_Near_Jump), 0xFFF55836(Code_Near_Jump), 0xFFF5583A(Code_Near_Jump)
  FFF55843  5B71              movu.b  r7, r1
  FFF55845  3F6805            rtsd    #14h, r6-r8
