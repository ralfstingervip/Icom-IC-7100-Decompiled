; ============================================================================
; Function: sub_FFF6822C
; Address:  0xFFF6822C - 0xFFF682F2 (size=241 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF68464 (sub_FFF68448) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF13E5E (sub_FFF13E5E) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF6822C..0xFFF682F2 ---
sub_FFF6822C:
  ; XREF IN: 0xFFF68464(Code_Near_Call)
  FFF6822C  7EA6              push.l  r6
  FFF6822E  0530BCFA          bsr.a   sub_FFF13E5E  ; XREF OUT: 0xFFF13E5E:sub_FFF13E5E
  FFF68232  FB62B81A0000      mov.l   #byte_1AB8, r6  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68238  5865              movu.b  [r6], r5
  FFF6823A  6115              cmp     #1, r5
  FFF6823C  3BA800            bne.w   loc_FFF682E4  ; XREF OUT: 0xFFF682E4:loc_FFF682E4
  FFF6823F  FB32B6CB0107      mov.l   #701CBB6h, r3
  FFF68245  5C34              movu.w  [r3], r4
  FFF68247  FBF2161C0100      mov.l   #byte_11C16, r15  ; XREF OUT: 0x00011C16:byte_11C16
  FFF6824D  06C53401          cmp     2[r3].uw, r4
  FFF68251  206D              beq.b   loc_FFF682BE  ; XREF OUT: 0xFFF682BE:loc_FFF682BE
  FFF68253  58F3              movu.b  [r15], r3
  FFF68255  6103              cmp     #0, r3
  FFF68257  2046              beq.b   loc_FFF6829D  ; XREF OUT: 0xFFF6829D:loc_FFF6829D
  FFF68259  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6825F  75441E            mov.l   #1Eh, r4
  FFF68262  F55418            btst    #4, 18h[r5].b
  FFF68265  14                beq.s   loc_FFF68269  ; XREF OUT: 0xFFF68269:loc_FFF68269
  FFF68266  754496            mov.l   #-6Ah, r4
loc_FFF68269:
  ; XREF IN: 0xFFF68265(Code_Near_Jump)
  FFF68269  F55418            btst    #4, 18h[r5].b
  FFF6826C  200C              beq.b   loc_FFF68278  ; XREF OUT: 0xFFF68278:loc_FFF68278
  FFF6826E  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF68274  F454              btst    #4, [r5].b
  FFF68276  2027              beq.b   loc_FFF6829D  ; XREF OUT: 0xFFF6829D:loc_FFF6829D
loc_FFF68278:
  ; XREF IN: 0xFFF6826C(Code_Near_Jump)
  FFF68278  FB22171C0100      mov.l   #byte_11C17, r2  ; XREF OUT: 0x00011C17:byte_11C17
  FFF6827E  5825              movu.b  [r2], r5
  FFF68280  6105              cmp     #0, r5
  FFF68282  201B              beq.b   loc_FFF6829D  ; XREF OUT: 0xFFF6829D:loc_FFF6829D
  FFF68284  06856403          cmp     0Ch[r6].l, r4
  FFF68288  2206              bgeu.b  loc_FFF6828E  ; XREF OUT: 0xFFF6828E:loc_FFF6828E
  FFF6828A  6603              mov.l   #0, r3
  FFF6828C  C3F3              mov.b   r3, [r15]
loc_FFF6828E:
  ; XREF IN: 0xFFF68288(Code_Near_Jump)
  FFF6828E  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF68294  5845              movu.b  [r4], r5
  FFF68296  6105              cmp     #0, r5
  FFF68298  1D                bne.s   loc_FFF6829D  ; XREF OUT: 0xFFF6829D:loc_FFF6829D
  FFF68299  6603              mov.l   #0, r3
  FFF6829B  C3F3              mov.b   r3, [r15]
loc_FFF6829D:
  ; XREF IN: 0xFFF68257(Code_Near_Jump), 0xFFF68276(Code_Near_Jump), 0xFFF68282(Code_Near_Jump), 0xFFF68298(Code_Near_Jump)
  FFF6829D  FB22F21A0100      mov.l   #byte_11AF2, r2  ; XREF OUT: 0x00011AF2:byte_11AF2
  FFF682A3  5825              movu.b  [r2], r5
  FFF682A5  6105              cmp     #0, r5
  FFF682A7  213D              bne.b   loc_FFF682E4  ; XREF OUT: 0xFFF682E4:loc_FFF682E4
  FFF682A9  FB42F31A0100      mov.l   #byte_11AF3, r4  ; XREF OUT: 0x00011AF3:byte_11AF3
  FFF682AF  5845              movu.b  [r4], r5
  FFF682B1  6105              cmp     #0, r5
  FFF682B3  2131              bne.b   loc_FFF682E4  ; XREF OUT: 0xFFF682E4:loc_FFF682E4
  FFF682B5  6103              cmp     #0, r3
  FFF682B7  212D              bne.b   loc_FFF682E4  ; XREF OUT: 0xFFF682E4:loc_FFF682E4
  FFF682B9  F82401            mov.b   #1, [r2]
  FFF682BC  2E28              bra.b   loc_FFF682E4  ; XREF OUT: 0xFFF682E4:loc_FFF682E4
loc_FFF682BE:
  ; XREF IN: 0xFFF68251(Code_Near_Jump)
  FFF682BE  58F5              movu.b  [r15], r5
  FFF682C0  6105              cmp     #0, r5
  FFF682C2  2122              bne.b   loc_FFF682E4  ; XREF OUT: 0xFFF682E4:loc_FFF682E4
  FFF682C4  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF682CA  5845              movu.b  [r4], r5
  FFF682CC  6155              cmp     #5, r5
  FFF682CE  2116              bne.b   loc_FFF682E4  ; XREF OUT: 0xFFF682E4:loc_FFF682E4
  FFF682D0  058EBBFA          bsr.a   sub_FFF13E5E  ; XREF OUT: 0xFFF13E5E:sub_FFF13E5E
  FFF682D4  6101              cmp     #0, r1
  FFF682D6  210E              bne.b   loc_FFF682E4  ; XREF OUT: 0xFFF682E4:loc_FFF682E4
  FFF682D8  FBF2161C0100      mov.l   #byte_11C16, r15  ; XREF OUT: 0x00011C16:byte_11C16
  FFF682DE  F8F401            mov.b   #1, [r15]
  FFF682E1  3E6300            mov.l   #0, 0Ch[r6]
loc_FFF682E4:
  ; XREF IN: 0xFFF6823C(Code_Near_Jump), 0xFFF682A7(Code_Near_Jump), 0xFFF682B3(Code_Near_Jump), 0xFFF682B7(Code_Near_Jump), 0xFFF682BC(Code_Near_Jump), 0xFFF682C2(Code_Near_Jump), 0xFFF682CE(Code_Near_Jump), 0xFFF682D6(Code_Near_Jump)
  FFF682E4  FB22171C0100      mov.l   #byte_11C17, r2  ; XREF OUT: 0x00011C17:byte_11C17
  FFF682EA  5821              movu.b  [r2], r1
  FFF682EC  7EB6              pop     r6
  FFF682EE  04E3BBFA          bra.a   loc_FFF13ED1  ; XREF OUT: 0xFFF13ED1:loc_FFF13ED1
; --- Chunk 0xFFF13ED1..0xFFF13EFC ---
loc_FFF13ED1:
  ; XREF IN: 0xFFF682EE(Code_Near_Jump)
  FFF13ED1  6040              sub     #4, sp
  FFF13ED3  5B15              movu.b  r1, r5
  FFF13ED5  E301              mov.l   r1, var_s0[sp]
  FFF13ED7  C301              mov.b   r1, var_s0[sp]
  FFF13ED9  6105              cmp     #0, r5
  FFF13EDB  211F              bne.b   loc_FFF13EFA  ; XREF OUT: 0xFFF13EFA:loc_FFF13EFA
  FFF13EDD  7FB8              clrpsw  i
loc_FFF13EDF:
  ; XREF IN: 0xFFF13EE4(Code_Near_Jump)
  FFF13EDF  FD6A05            mvfc    psw, r5
  FFF13EE2  7D05              btst    #10h, r5
  FFF13EE4  21FB              bne.b   loc_FFF13EDF  ; XREF OUT: 0xFFF13EDF:loc_FFF13EDF
  FFF13EE6  6605              mov.l   #0, r5
  FFF13EE8  FB42B6CB0107      mov.l   #701CBB6h, r4
  FFF13EEE  E345              mov.l   r5, [r4]
  FFF13EF0  FB42F21A0100      mov.l   #byte_11AF2, r4  ; XREF OUT: 0x00011AF2:byte_11AF2
  FFF13EF6  C345              mov.b   r5, [r4]
  FFF13EF8  7FA8              setpsw  i
loc_FFF13EFA:
  ; XREF IN: 0xFFF13EDB(Code_Near_Jump)
  FFF13EFA  6701              rtsd    #1
