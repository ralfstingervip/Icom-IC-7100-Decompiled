; ============================================================================
; Function: sub_FFF1922B
; Address:  0xFFF1922B - 0xFFF192AF (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD27 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF1922B:
  ; XREF IN: 0xFFF1BD27(Code_Near_Call)
  FFF1922B  7EA6              push.l  r6
  FFF1922D  FB5EFFFF00        mov.l   #byte_FFFF, r5  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF19232  FB32202D0000      mov.l   #byte_2D20, r3  ; XREF OUT: 0x00002D20:byte_2D20
  FFF19238  D335              mov.w   r5, [r3]
  FFF1923A  91B5              mov.w   r5, 0Ch[r3]
  FFF1923C  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF19242  3C3AFF            mov.b   #-1, 0Ah[r3]
  FFF19245  6612              mov.l   #1, r2
  FFF19247  F55503            btst    #5, 3[r5].b
  FFF1924A  19                bne.s   loc_FFF19253  ; XREF OUT: 0xFFF19253:loc_FFF19253
  FFF1924B  6602              mov.l   #0, r2
  FFF1924D  F55403            btst    #4, 3[r5].b
  FFF19250  13                beq.s   loc_FFF19253  ; XREF OUT: 0xFFF19253:loc_FFF19253
  FFF19251  6622              mov.l   #2, r2
loc_FFF19253:
  ; XREF IN: 0xFFF1924A(Code_Near_Jump), 0xFFF19250(Code_Near_Jump)
  FFF19253  FB5208D50000      mov.l   #byte_D508, r5  ; XREF OUT: 0x0000D508:byte_D508
  FFF19259  B059              movu.b  1[r5], r1
  FFF1925B  5853              movu.b  [r5], r3
  FFF1925D  EF25              mov.l   r2, r5
  FFF1925F  FB4287AEF9FF      mov.l   #unk_FFF9AE87, r4  ; XREF OUT: 0xFFF9AE87:unk_FFF9AE87
  FFF19265  63A5              mul     #0Ah, r5
  FFF19267  4B54              add     r5, r4
  FFF19269  6656              mov.l   #5, r6
  FFF1926B  FBF20C2D0000      mov.l   #byte_2D0C, r15  ; XREF OUT: 0x00002D0C:byte_2D0C
loc_FFF19271:
  ; XREF IN: 0xFFF192AA(Code_Near_Jump)
  FFF19271  FD3842            movu.b  [r4+], r2
  FFF19274  4B32              add     r3, r2
  FFF19276  7612DA06          mul     #6DAh, r2
  FFF1927A  FD749264          divu    #64h, r2 ; 'd'
  FFF1927E  EF25              mov.l   r2, r5
  FFF19280  FD3842            movu.b  [r4+], r2
  FFF19283  7615FF03          mul     #3FFh, r5
  FFF19287  4B12              add     r1, r2
  FFF19289  7612DA06          mul     #6DAh, r2
  FFF1928D  FD7895E40C        divu    #0CE4h, r5
  FFF19292  FD749264          divu    #64h, r2 ; 'd'
  FFF19296  D3F5              mov.w   r5, [r15]
  FFF19298  EF25              mov.l   r2, r5
  FFF1929A  7615FF03          mul     #3FFh, r5
  FFF1929E  FD7895E40C        divu    #0CE4h, r5
  FFF192A3  D7F505            mov.w   r5, 0Ah[r15]
  FFF192A6  622F              add     #2, r15
  FFF192A8  6016              sub     #1, r6
  FFF192AA  21C7              bne.b   loc_FFF19271  ; XREF OUT: 0xFFF19271:loc_FFF19271
  FFF192AC  3F6601            rtsd    #4, r6-r6
