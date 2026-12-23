; ============================================================================
; Function: sub_FFF3B40E
; Address:  0xFFF3B40E - 0xFFF3B4A0 (size=146 bytes, chunks=1)
; Callees (9):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4F9DB (sub_FFF4F9DB) [Code_Near_Call]
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9ED6C: 'CQCQCQ  '
; ============================================================================

sub_FFF3B40E:
  ; XREF IN: 0xFFF86B38(Data_Offset)
  FFF3B40E  6E67              pushm   r6-r7
  FFF3B410  60C0              sub     #0Ch, sp
  FFF3B412  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B418  5845              movu.b  [r4], r5
  FFF3B41A  6105              cmp     #0, r5
  FFF3B41C  2177              bne.b   loc_FFF3B493  ; XREF OUT: 0xFFF3B493:loc_FFF3B493
  FFF3B41E  05163500          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3B422  05F03500          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3B426  FB22D0D50000      mov.l   #byte_D5D0, r2  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF3B42C  EF01              mov.l   sp, r1
  FFF3B42E  053FC701          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF3B432  FB226CEDF9FF      mov.l   #aCqcqcq, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9ED6C:aCqcqcq
  FFF3B438  EF01              mov.l   sp, r1
  FFF3B43A  6683              mov.l   #8, r3
  FFF3B43C  05BF0104          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF3B440  6607              mov.l   #0, r7
  FFF3B442  6101              cmp     #0, r1
  FFF3B444  2049              beq.b   loc_FFF3B48D  ; XREF OUT: 0xFFF3B48D:loc_FFF3B48D
  FFF3B446  05954501          bsr.a   sub_FFF4F9DB  ; XREF OUT: 0xFFF4F9DB:sub_FFF4F9DB
  FFF3B44A  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3B450  6606              mov.l   #0, r6
  FFF3B452  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF3B454  F456              btst    #6, [r5].b
  FFF3B456  2111              bne.b   loc_FFF3B467  ; XREF OUT: 0xFFF3B467:loc_FFF3B467
  FFF3B458  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3B45E  B14D              movu.b  5[r4], r5
  FFF3B460  FD74C506          tst     #6, r5
  FFF3B464  13                beq.s   loc_FFF3B467  ; XREF OUT: 0xFFF3B467:loc_FFF3B467
  FFF3B465  6616              mov.l   #1, r6
loc_FFF3B467:
  ; XREF IN: 0xFFF3B456(Code_Near_Jump), 0xFFF3B464(Code_Near_Jump)
  FFF3B467  B205              movu.b  0Ch+var_4[sp], r5
  FFF3B469  6125              cmp     #2, r5
  FFF3B46B  2114              bne.b   loc_FFF3B47F  ; XREF OUT: 0xFFF3B47F:loc_FFF3B47F
  FFF3B46D  B909              movu.w  0Ch+var_2[sp], r1
  FFF3B46F  05F6D801          bsr.a   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF3B473  6101              cmp     #0, r1
  FFF3B475  2018              beq.b   loc_FFF3B48D  ; XREF OUT: 0xFFF3B48D:loc_FFF3B48D
  FFF3B477  6605              mov.l   #0, r5
  FFF3B479  6106              cmp     #0, r6
  FFF3B47B  210E              bne.b   loc_FFF3B489  ; XREF OUT: 0xFFF3B489:loc_FFF3B489
  FFF3B47D  2E0E              bra.b   loc_FFF3B48B  ; XREF OUT: 0xFFF3B48B:loc_FFF3B48B
loc_FFF3B47F:
  ; XREF IN: 0xFFF3B46B(Code_Near_Jump)
  FFF3B47F  6115              cmp     #1, r5
  FFF3B481  210C              bne.b   loc_FFF3B48D  ; XREF OUT: 0xFFF3B48D:loc_FFF3B48D
  FFF3B483  6106              cmp     #0, r6
  FFF3B485  14                beq.s   loc_FFF3B489  ; XREF OUT: 0xFFF3B489:loc_FFF3B489
  FFF3B486  6625              mov.l   #2, r5
  FFF3B488  0B                bra.s   loc_FFF3B48B  ; XREF OUT: 0xFFF3B48B:loc_FFF3B48B
loc_FFF3B489:
  ; XREF IN: 0xFFF3B47B(Code_Near_Jump), 0xFFF3B485(Code_Near_Jump)
  FFF3B489  6615              mov.l   #1, r5
loc_FFF3B48B:
  ; XREF IN: 0xFFF3B47D(Code_Near_Jump), 0xFFF3B488(Code_Near_Jump)
  FFF3B48B  EF57              mov.l   r5, r7
loc_FFF3B48D:
  ; XREF IN: 0xFFF3B444(Code_Near_Jump), 0xFFF3B475(Code_Near_Jump), 0xFFF3B481(Code_Near_Jump)
  FFF3B48D  5B71              movu.b  r7, r1
  FFF3B48F  05EC03FF          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3B493:
  ; XREF IN: 0xFFF3B41C(Code_Near_Jump)
  FFF3B493  6601              mov.l   #0, r1
  FFF3B495  051804FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B499  054C3FFD          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF3B49D  3F6705            rtsd    #14h, r6-r7
