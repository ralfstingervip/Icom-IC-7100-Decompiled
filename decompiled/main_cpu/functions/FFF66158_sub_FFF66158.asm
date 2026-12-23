; ============================================================================
; Function: sub_FFF66158
; Address:  0xFFF66158 - 0xFFF661B5 (size=93 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6BD38 (sub_FFF6BCEC) [Code_Near_Call]
;   <- 0xFFF6BD4A (sub_FFF6BD3E) [Code_Near_Jump]
;   <- 0xFFF6BD55 (sub_FFF6BD4F) [Code_Near_Jump]
;   <- 0xFFF6BDDF (sub_FFF6BDA3) [Code_Near_Call]
; ============================================================================

sub_FFF66158:
  ; XREF IN: 0xFFF6BD38(Code_Near_Call), 0xFFF6BD4A(Code_Near_Jump), 0xFFF6BD55(Code_Near_Jump), 0xFFF6BDDF(Code_Near_Call)
  FFF66158  FB32B81A0000      mov.l   #byte_1AB8, r3  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6615E  B03C              movu.b  1[r3], r4
  FFF66160  6114              cmp     #1, r4
  FFF66162  15                beq.s   loc_FFF66167  ; XREF OUT: 0xFFF66167:loc_FFF66167
  FFF66163  6124              cmp     #2, r4
  FFF66165  214F              bne.b   loc_FFF661B4  ; XREF OUT: 0xFFF661B4:loc_FFF661B4
loc_FFF66167:
  ; XREF IN: 0xFFF66162(Code_Near_Jump)
  FFF66167  740101000080      cmp     #-7FFFFFFFh, r1
  FFF6616D  201B              beq.b   loc_FFF66188  ; XREF OUT: 0xFFF66188:loc_FFF66188
  FFF6616F  7401FFFFFF7F      cmp     #7FFFFFFFh, r1
  FFF66175  2013              beq.b   loc_FFF66188  ; XREF OUT: 0xFFF66188:loc_FFF66188
  FFF66177  7115F7            add     #-9, r1, r5
  FFF6617A  6101              cmp     #0, r1
  FFF6617C  2905              blt.b   loc_FFF66181  ; XREF OUT: 0xFFF66181:loc_FFF66181
  FFF6617E  711509            add     #9, r1, r5
loc_FFF66181:
  ; XREF IN: 0xFFF6617C(Code_Near_Jump)
  FFF66181  FD74850A          div     #0Ah, r5
  FFF66185  A1BD              mov.l   r5, 1Ch[r3]
  FFF66187  0D                bra.s   loc_FFF6618C  ; XREF OUT: 0xFFF6618C:loc_FFF6618C
loc_FFF66188:
  ; XREF IN: 0xFFF6616D(Code_Near_Jump), 0xFFF66175(Code_Near_Jump)
  FFF66188  EF15              mov.l   r1, r5
  FFF6618A  A1B9              mov.l   r1, 1Ch[r3]
loc_FFF6618C:
  ; XREF IN: 0xFFF66187(Code_Near_Jump)
  FFF6618C  6105              cmp     #0, r5
  FFF6618E  210D              bne.b   loc_FFF6619B  ; XREF OUT: 0xFFF6619B:loc_FFF6619B
  FFF66190  FB56FF            mov.l   #-1, r5
  FFF66193  6101              cmp     #0, r1
  FFF66195  2904              blt.b   loc_FFF66199  ; XREF OUT: 0xFFF66199:loc_FFF66199
  FFF66197  6615              mov.l   #1, r5
loc_FFF66199:
  ; XREF IN: 0xFFF66195(Code_Near_Jump)
  FFF66199  A1BD              mov.l   r5, 1Ch[r3]
loc_FFF6619B:
  ; XREF IN: 0xFFF6618E(Code_Near_Jump)
  FFF6619B  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF661A1  6114              cmp     #1, r4
  FFF661A3  FCED5018          bmeq    #3, 18h[r5].b
  FFF661A7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF661AD  F056              bset    #6, [r5].b
  FFF661AF  F054              bset    #4, [r5].b
  FFF661B1  3C3103            mov.b   #3, 1[r3]
loc_FFF661B4:
  ; XREF IN: 0xFFF66165(Code_Near_Jump)
  FFF661B4  02                rts
