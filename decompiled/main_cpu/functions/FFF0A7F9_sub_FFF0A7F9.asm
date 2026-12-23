; ============================================================================
; Function: sub_FFF0A7F9
; Address:  0xFFF0A7F9 - 0xFFF0A830 (size=55 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF08C88 (sub_FFF08C88) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF0A7F9:
  ; XREF IN: 0xFFF7DB4C(Data_Offset)
  FFF0A7F9  7EA6              push.l  r6
  FFF0A7FB  FB12C6890000      mov.l   #byte_89C6, r1  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0A801  3987E4            bsr.w   sub_FFF08C88  ; XREF OUT: 0xFFF08C88:sub_FFF08C88
  FFF0A804  6606              mov.l   #0, r6
  FFF0A806  7701FFFF00        cmp     #0FFFFh, r1
  FFF0A80B  201E              beq.b   loc_FFF0A829  ; XREF OUT: 0xFFF0A829:loc_FFF0A829
  FFF0A80D  FB428282F8FF      mov.l   #unk_FFF88282, r4  ; XREF OUT: 0xFFF88282:unk_FFF88282
  FFF0A813  6C21              shll    #2, r1
  FFF0A815  4B14              add     r1, r4
  FFF0A817  B04D              movu.b  1[r4], r5
  FFF0A819  5843              movu.b  [r4], r3
  FFF0A81B  6125              cmp     #2, r5
  FFF0A81D  210E              bne.b   loc_FFF0A82B  ; XREF OUT: 0xFFF0A82B:loc_FFF0A82B
  FFF0A81F  6143              cmp     #4, r3
  FFF0A821  1A                bne.s   loc_FFF0A82B  ; XREF OUT: 0xFFF0A82B:loc_FFF0A82B
  FFF0A822  05888D03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A826  6101              cmp     #0, r1
  FFF0A828  13                beq.s   loc_FFF0A82B  ; XREF OUT: 0xFFF0A82B:loc_FFF0A82B
loc_FFF0A829:
  ; XREF IN: 0xFFF0A80B(Code_Near_Jump)
  FFF0A829  6616              mov.l   #1, r6
loc_FFF0A82B:
  ; XREF IN: 0xFFF0A81D(Code_Near_Jump), 0xFFF0A821(Code_Near_Jump), 0xFFF0A828(Code_Near_Jump)
  FFF0A82B  EF61              mov.l   r6, r1
  FFF0A82D  3F6601            rtsd    #4, r6-r6
