; ============================================================================
; Function: sub_FFF26956
; Address:  0xFFF26956 - 0xFFF26A5C (size=262 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28995 (sub_FFF288CC) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF0C1B1 (sub_FFF0C1B1) [Code_Near_Call]
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF0C20F (sub_FFF0C20F) [Code_Near_Call]
;   -> 0xFFF26BB9 (sub_FFF26BB9) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; Strings referenced (2):
;   0xFFF9E84B: ' OUT'
;   0xFFF9E857: ' END'
; ============================================================================

sub_FFF26956:
  ; XREF IN: 0xFFF28995(Code_Near_Call)
  FFF26956  6E68              pushm   r6-r8
  FFF26958  EF16              mov.l   r1, r6
  FFF2695A  055758FE          bsr.a   sub_FFF0C1B1  ; XREF OUT: 0xFFF0C1B1:sub_FFF0C1B1
  FFF2695E  FB82FAB10000      mov.l   #byte_B1FA, r8  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF26964  EF17              mov.l   r1, r7
  FFF26966  F88417            mov.b   #17h, [r8]
  FFF26969  FB1217B20000      mov.l   #byte_B217, r1  ; XREF OUT: 0x0000B217:byte_B217
  FFF2696F  7542AC            mov.l   #-54h, r2
  FFF26972  5B66              movu.b  r6, r6
  FFF26974  05437D00          bsr.a   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF26978  6116              cmp     #1, r6
  FFF2697A  2016              beq.b   loc_FFF26990  ; XREF OUT: 0xFFF26990:loc_FFF26990
  FFF2697C  6126              cmp     #2, r6
  FFF2697E  2029              beq.b   loc_FFF269A7  ; XREF OUT: 0xFFF269A7:loc_FFF269A7
  FFF26980  6136              cmp     #3, r6
  FFF26982  203F              beq.b   loc_FFF269C1  ; XREF OUT: 0xFFF269C1:loc_FFF269C1
  FFF26984  6156              cmp     #5, r6
  FFF26986  206F              beq.b   loc_FFF269F5  ; XREF OUT: 0xFFF269F5:loc_FFF269F5
  FFF26988  6146              cmp     #4, r6
  FFF2698A  3A7E00            beq.w   loc_FFF26A08  ; XREF OUT: 0xFFF26A08:loc_FFF26A08
  FFF2698D  38A000            bra.w   loc_FFF26A2D  ; XREF OUT: 0xFFF26A2D:loc_FFF26A2D
loc_FFF26990:
  ; XREF IN: 0xFFF2697A(Code_Near_Jump)
  FFF26990  6107              cmp     #0, r7
  FFF26992  FCDB50            sceq.l  r5
  FFF26995  C7851F            mov.b   r5, 1Fh[r8]
  FFF26998  3B9500            bne.w   loc_FFF26A2D  ; XREF OUT: 0xFFF26A2D:loc_FFF26A2D
  FFF2699B  FB42C78A0000      mov.l   #byte_8AC7, r4  ; XREF OUT: 0x00008AC7:byte_8AC7
  FFF269A1  C44820            mov.b   [r4], 20h[r8]
  FFF269A4  388900            bra.w   loc_FFF26A2D  ; XREF OUT: 0xFFF26A2D:loc_FFF26A2D
loc_FFF269A7:
  ; XREF IN: 0xFFF2697E(Code_Near_Jump)
  FFF269A7  F9841F04          mov.b   #4, 1Fh[r8]
  FFF269AB  05D05400          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF269AF  FB2246E8F9FF      mov.l   #unk_FFF9E846, r2  ; XREF OUT: 0xFFF9E846:unk_FFF9E846
  FFF269B5  6101              cmp     #0, r1
  FFF269B7  2129              bne.b   loc_FFF269E0  ; XREF OUT: 0xFFF269E0:loc_FFF269E0
  FFF269B9  FB2242E8F9FF      mov.l   #aIn, r2; " IN"  ; XREF OUT: 0xFFF9E842:aIn
  FFF269BF  2E21              bra.b   loc_FFF269E0  ; XREF OUT: 0xFFF269E0:loc_FFF269E0
loc_FFF269C1:
  ; XREF IN: 0xFFF26982(Code_Near_Jump)
  FFF269C1  6107              cmp     #0, r7
  FFF269C3  16                beq.s   loc_FFF269C9  ; XREF OUT: 0xFFF269C9:loc_FFF269C9
  FFF269C4  F9841F03          mov.b   #3, 1Fh[r8]
  FFF269C8  0D                bra.s   loc_FFF269CD  ; XREF OUT: 0xFFF269CD:loc_FFF269CD
loc_FFF269C9:
  ; XREF IN: 0xFFF269C3(Code_Near_Jump)
  FFF269C9  F9841F02          mov.b   #2, 1Fh[r8]
loc_FFF269CD:
  ; XREF IN: 0xFFF269C8(Code_Near_Jump)
  FFF269CD  05AE5400          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF269D1  FB2250E8F9FF      mov.l   #unk_FFF9E850, r2  ; XREF OUT: 0xFFF9E850:unk_FFF9E850
  FFF269D7  6101              cmp     #0, r1
  FFF269D9  1F                bne.s   loc_FFF269E0  ; XREF OUT: 0xFFF269E0:loc_FFF269E0
  FFF269DA  FB224BE8F9FF      mov.l   #aOut, r2; " OUT"  ; XREF OUT: 0xFFF9E84B:aOut
loc_FFF269E0:
  ; XREF IN: 0xFFF269B7(Code_Near_Jump), 0xFFF269BF(Code_Near_Jump), 0xFFF269D9(Code_Near_Jump)
  FFF269E0  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF269E6  052141FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF269EA  FB42C78A0000      mov.l   #byte_8AC7, r4  ; XREF OUT: 0x00008AC7:byte_8AC7
  FFF269F0  C44821            mov.b   [r4], 21h[r8]
  FFF269F3  2E3A              bra.b   loc_FFF26A2D  ; XREF OUT: 0xFFF26A2D:loc_FFF26A2D
loc_FFF269F5:
  ; XREF IN: 0xFFF26986(Code_Near_Jump)
  FFF269F5  FB42C78A0000      mov.l   #byte_8AC7, r4  ; XREF OUT: 0x00008AC7:byte_8AC7
  FFF269FB  5845              movu.b  [r4], r5
  FFF269FD  F9841F06          mov.b   #6, 1Fh[r8]
  FFF26A01  6415              and     #1, r5
  FFF26A03  C78520            mov.b   r5, 20h[r8]
  FFF26A06  2E27              bra.b   loc_FFF26A2D  ; XREF OUT: 0xFFF26A2D:loc_FFF26A2D
loc_FFF26A08:
  ; XREF IN: 0xFFF2698A(Code_Near_Jump)
  FFF26A08  F9841F05          mov.b   #5, 1Fh[r8]
  FFF26A0C  056F5400          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF26A10  FB225CE8F9FF      mov.l   #unk_FFF9E85C, r2  ; XREF OUT: 0xFFF9E85C:unk_FFF9E85C
  FFF26A16  6101              cmp     #0, r1
  FFF26A18  1F                bne.s   loc_FFF26A1F  ; XREF OUT: 0xFFF26A1F:loc_FFF26A1F
  FFF26A19  FB2257E8F9FF      mov.l   #aEnd, r2; " END"  ; XREF OUT: 0xFFF9E857:aEnd
loc_FFF26A1F:
  ; XREF IN: 0xFFF26A18(Code_Near_Jump)
  FFF26A1F  FB12FBB10000      mov.l   #byte_B1FB, r1  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF26A25  05E240FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF26A29  F9842064          mov.b   #64h, 20h[r8] ; 'd'
loc_FFF26A2D:
  ; XREF IN: 0xFFF2698D(Code_Near_Jump), 0xFFF26998(Code_Near_Jump), 0xFFF269A4(Code_Near_Jump), 0xFFF269F3(Code_Near_Jump), 0xFFF26A06(Code_Near_Jump)
  FFF26A2D  6126              cmp     #2, r6
  FFF26A2F  15                beq.s   loc_FFF26A34  ; XREF OUT: 0xFFF26A34:loc_FFF26A34
  FFF26A30  6136              cmp     #3, r6
  FFF26A32  211D              bne.b   loc_FFF26A4F  ; XREF OUT: 0xFFF26A4F:loc_FFF26A4F
loc_FFF26A34:
  ; XREF IN: 0xFFF26A2F(Code_Near_Jump)
  FFF26A34  05DB57FE          bsr.a   sub_FFF0C20F  ; XREF OUT: 0xFFF0C20F:sub_FFF0C20F
  FFF26A38  EF13              mov.l   r1, r3
  FFF26A3A  6040              sub     #4, sp
  FFF26A3C  F80464            mov.b   #64h, 4+var_4[sp] ; 'd'
  FFF26A3F  FB121AB20000      mov.l   #byte_B21A, r1  ; XREF OUT: 0x0000B21A:byte_B21A
  FFF26A45  6604              mov.l   #0, r4
  FFF26A47  754264            mov.l   #64h, r2 ; 'd'
  FFF26A4A  396F01            bsr.w   sub_FFF26BB9  ; XREF OUT: 0xFFF26BB9:sub_FFF26BB9
  FFF26A4D  6240              add     #4, sp
loc_FFF26A4F:
  ; XREF IN: 0xFFF26A32(Code_Near_Jump)
  FFF26A4F  FB221CB20000      mov.l   #byte_B21C, r2  ; XREF OUT: 0x0000B21C:byte_B21C
  FFF26A55  6601              mov.l   #0, r1
  FFF26A57  6F68              popm    r6-r8
  FFF26A59  38C6E5            bra.w   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
