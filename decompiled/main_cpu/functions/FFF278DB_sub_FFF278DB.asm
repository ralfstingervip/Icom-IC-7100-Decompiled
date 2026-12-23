; ============================================================================
; Function: sub_FFF278DB
; Address:  0xFFF278DB - 0xFFF27959 (size=126 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF04C49 (sub_FFF04C49) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9BA7D: 'OFF '
; ============================================================================

sub_FFF278DB:
  ; XREF IN: 0xFFF84840(Data_Offset)
  FFF278DB  6E6B              pushm   r6-r11
  FFF278DD  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF278E3  B251              movu.b  8[r5], r1
  FFF278E5  FB627EC10000      mov.l   #byte_C17E, r6  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF278EB  64F1              and     #0Fh, r1
  FFF278ED  058C6BFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF278F1  EF15              mov.l   r1, r5
  FFF278F3  6335              mul     #3, r5
  FFF278F5  4B56              add     r5, r6
  FFF278F7  EF1A              mov.l   r1, r10
  FFF278F9  EF1B              mov.l   r1, r11
  FFF278FB  6608              mov.l   #0, r8
  FFF278FD  6639              mov.l   #3, r9
  FFF278FF  FB72A2B20000      mov.l   #byte_B2A2, r7  ; XREF OUT: 0x0000B2A2:byte_B2A2
loc_FFF27905:
  ; XREF IN: 0xFFF27930(Code_Near_Jump)
  FFF27905  614B              cmp     #4, r11
  FFF27907  17                beq.s   loc_FFF2790E  ; XREF OUT: 0xFFF2790E:loc_FFF2790E
  FFF27908  616B              cmp     #6, r11
  FFF2790A  14                beq.s   loc_FFF2790E  ; XREF OUT: 0xFFF2790E:loc_FFF2790E
  FFF2790B  615B              cmp     #5, r11
  FFF2790D  1F                bne.s   loc_FFF27914  ; XREF OUT: 0xFFF27914:loc_FFF27914
loc_FFF2790E:
  ; XREF IN: 0xFFF27907(Code_Near_Jump), 0xFFF2790A(Code_Near_Jump)
  FFF2790E  754110            mov.l   #10h, r1
  FFF27911  6108              cmp     #0, r8
  FFF27913  19                bne.s   loc_FFF2791C  ; XREF OUT: 0xFFF2791C:loc_FFF2791C
loc_FFF27914:
  ; XREF IN: 0xFFF2790D(Code_Near_Jump)
  FFF27914  5862              movu.b  [r6], r2
  FFF27916  EFA1              mov.l   r10, r1
  FFF27918  0531D3FD          bsr.a   sub_FFF04C49  ; XREF OUT: 0xFFF04C49:sub_FFF04C49
loc_FFF2791C:
  ; XREF IN: 0xFFF27913(Code_Near_Jump)
  FFF2791C  FB427DBAF9FF      mov.l   #unk_FFF9BA7D, r4  ; XREF OUT: 0xFFF9BA7D:unk_FFF9BA7D
  FFF27922  6C21              shll    #2, r1
  FFF27924  4B14              add     r1, r4
  FFF27926  E047              mov.l   [r4], [r7]
  FFF27928  6218              add     #1, r8
  FFF2792A  6216              add     #1, r6
  FFF2792C  6247              add     #4, r7
  FFF2792E  6019              sub     #1, r9
  FFF27930  21D5              bne.b   loc_FFF27905  ; XREF OUT: 0xFFF27905:loc_FFF27905
  FFF27932  FB42FFD50000      mov.l   #byte_D5FF, r4  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF27938  5843              movu.b  [r4], r3
  FFF2793A  FB527ABAF9FF      mov.l   #unk_FFF9BA7A, r5  ; XREF OUT: 0xFFF9BA7A:unk_FFF9BA7A
  FFF27940  FEC354            movu.b  [r3, r5], r4
  FFF27943  FB32AEB20000      mov.l   #byte_B2AE, r3  ; XREF OUT: 0x0000B2AE:byte_B2AE
  FFF27949  FB52C1BAF9FF      mov.l   #(aS_3+5), r5; ""  ; XREF OUT: 0xFFF9BAC1
  FFF2794F  C334              mov.b   r4, [r3]
  FFF27951  FECA54            movu.b  [r10, r5], r4
  FFF27954  803C              mov.b   r4, 1[r3]
  FFF27956  3F6B06            rtsd    #18h, r6-r11
