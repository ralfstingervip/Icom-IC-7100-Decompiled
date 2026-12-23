; ============================================================================
; Function: sub_FFF318D0
; Address:  0xFFF318D0 - 0xFFF31967 (size=151 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF55953 (sub_FFF55953) [Code_Near_Call]
;   -> 0xFFF5595C (sub_FFF5595C) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9EAFB: 'MEMORY'
;   0xFFF9EACE: '(No Group)'
;   0xFFF9EB0B: 'GROUP'
; ============================================================================

sub_FFF318D0:
  ; XREF IN: 0xFFF81A64(Data_Offset)
  FFF318D0  6E67              pushm   r6-r7
  FFF318D2  39F1CD            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF318D5  39A6A5            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF318D8  EF16              mov.l   r1, r6
  FFF318DA  05794002          bsr.a   sub_FFF55953  ; XREF OUT: 0xFFF55953:sub_FFF55953
  FFF318DE  6121              cmp     #2, r1
  FFF318E0  2114              bne.b   loc_FFF318F4  ; XREF OUT: 0xFFF318F4:loc_FFF318F4
  FFF318E2  FB2202EBF9FF      mov.l   #unk_FFF9EB02, r2  ; XREF OUT: 0xFFF9EB02:unk_FFF9EB02
  FFF318E8  6106              cmp     #0, r6
  FFF318EA  2170              bne.b   loc_FFF3195A  ; XREF OUT: 0xFFF3195A:loc_FFF3195A
  FFF318EC  FB22FBEAF9FF      mov.l   #aMemory, r2; "MEMORY"  ; XREF OUT: 0xFFF9EAFB:aMemory
  FFF318F2  2E68              bra.b   loc_FFF3195A  ; XREF OUT: 0xFFF3195A:loc_FFF3195A
loc_FFF318F4:
  ; XREF IN: 0xFFF318E0(Code_Near_Jump)
  FFF318F4  05684002          bsr.a   sub_FFF5595C  ; XREF OUT: 0xFFF5595C:sub_FFF5595C
  FFF318F8  6101              cmp     #0, r1
  FFF318FA  2114              bne.b   loc_FFF3190E  ; XREF OUT: 0xFFF3190E:loc_FFF3190E
  FFF318FC  FB22D9EAF9FF      mov.l   #unk_FFF9EAD9, r2  ; XREF OUT: 0xFFF9EAD9:unk_FFF9EAD9
  FFF31902  6106              cmp     #0, r6
  FFF31904  2156              bne.b   loc_FFF3195A  ; XREF OUT: 0xFFF3195A:loc_FFF3195A
  FFF31906  FB22CEEAF9FF      mov.l   #aNoGroup, r2; "(No Group)"  ; XREF OUT: 0xFFF9EACE:aNoGroup
  FFF3190C  2E4E              bra.b   loc_FFF3195A  ; XREF OUT: 0xFFF3195A:loc_FFF3195A
loc_FFF3190E:
  ; XREF IN: 0xFFF318FA(Code_Near_Jump)
  FFF3190E  054E4002          bsr.a   sub_FFF5595C  ; XREF OUT: 0xFFF5595C:sub_FFF5595C
  FFF31912  7117FF            add     #-1, r1, r7
  FFF31915  6106              cmp     #0, r6
  FFF31917  18                bne.s   loc_FFF3191F  ; XREF OUT: 0xFFF3191F:loc_FFF3191F
  FFF31918  FB620BEBF9FF      mov.l   #aGroup, r6; "GROUP"  ; XREF OUT: 0xFFF9EB0B:aGroup
  FFF3191E  0F                bra.s   loc_FFF31925  ; XREF OUT: 0xFFF31925:loc_FFF31925
loc_FFF3191F:
  ; XREF IN: 0xFFF31917(Code_Near_Jump)
  FFF3191F  FB6211EBF9FF      mov.l   #unk_FFF9EB11, r6  ; XREF OUT: 0xFFF9EB11:unk_FFF9EB11
loc_FFF31925:
  ; XREF IN: 0xFFF3191E(Code_Near_Jump)
  FFF31925  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF3192B  EF62              mov.l   r6, r2
  FFF3192D  05DA91FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF31931  EF61              mov.l   r6, r1
  FFF31933  6602              mov.l   #0, r2
  FFF31935  FB36FF            mov.l   #-1, r3
  FFF31938  7F80              suntil.b
  FFF3193A  FB46FE            mov.l   #-2, r4
  FFF3193D  4334              sub     r3, r4
  FFF3193F  5B45              movu.b  r4, r5
  FFF31941  754420            mov.l   #20h, r4 ; ' '
  FFF31944  FBF2FBB10000      mov.l   #byte_B1FB, r15  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF3194A  FE05F4            mov.b   r4, [r5, r15]
  FFF3194D  6215              add     #1, r5
  FFF3194F  717441            add     #41h, r7, r4 ; 'A'
  FFF31952  5B55              movu.b  r5, r5
  FFF31954  FE05F4            mov.b   r4, [r5, r15]
  FFF31957  3F6702            rtsd    #8, r6-r7
loc_FFF3195A:
  ; XREF IN: 0xFFF318EA(Code_Near_Jump), 0xFFF318F2(Code_Near_Jump), 0xFFF31904(Code_Near_Jump), 0xFFF3190C(Code_Near_Jump)
  FFF3195A  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF31960  05A791FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF31964  3F6702            rtsd    #8, r6-r7
