; ============================================================================
; Function: sub_FFF6846E
; Address:  0xFFF6846E - 0xFFF68513 (size=165 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E21 (sub_FFF64DFE) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF662DF (sub_FFF662DF) [Code_Near_Call]
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Call]
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Jump]
; ============================================================================

sub_FFF6846E:
  ; XREF IN: 0xFFF64E21(Code_Near_Call)
  FFF6846E  FB22E6DA0000      mov.l   #byte_DAE6, r2  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF68474  5825              movu.b  [r2], r5
  FFF68476  6105              cmp     #0, r5
  FFF68478  216E              bne.b   loc_FFF684E6  ; XREF OUT: 0xFFF684E6:loc_FFF684E6
  FFF6847A  05AFACFF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF6847E  6101              cmp     #0, r1
  FFF68480  2A66              bgt.b   loc_FFF684E6  ; XREF OUT: 0xFFF684E6:loc_FFF684E6
  FFF68482  FB42251A0100      mov.l   #byte_11A25, r4  ; XREF OUT: 0x00011A25:byte_11A25
  FFF68488  5845              movu.b  [r4], r5
  FFF6848A  6105              cmp     #0, r5
  FFF6848C  215A              bne.b   loc_FFF684E6  ; XREF OUT: 0xFFF684E6:loc_FFF684E6
  FFF6848E  FB42321C0100      mov.l   #byte_11C32, r4  ; XREF OUT: 0x00011C32:byte_11C32
  FFF68494  5845              movu.b  [r4], r5
  FFF68496  6105              cmp     #0, r5
  FFF68498  214E              bne.b   loc_FFF684E6  ; XREF OUT: 0xFFF684E6:loc_FFF684E6
  FFF6849A  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF684A0  5845              movu.b  [r4], r5
  FFF684A2  6105              cmp     #0, r5
  FFF684A4  2142              bne.b   loc_FFF684E6  ; XREF OUT: 0xFFF684E6:loc_FFF684E6
  FFF684A6  FB32E3C30000      mov.l   #byte_C3E3, r3  ; XREF OUT: 0x0000C3E3:byte_C3E3
  FFF684AC  5835              movu.b  [r3], r5
  FFF684AE  6115              cmp     #1, r5
  FFF684B0  2136              bne.b   loc_FFF684E6  ; XREF OUT: 0xFFF684E6:loc_FFF684E6
  FFF684B2  05D52E00          bsr.a   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF684B6  6121              cmp     #2, r1
  FFF684B8  1E                bne.s   loc_FFF684BE  ; XREF OUT: 0xFFF684BE:loc_FFF684BE
  FFF684B9  3926DE            bsr.w   sub_FFF662DF  ; XREF OUT: 0xFFF662DF:sub_FFF662DF
  FFF684BC  2E2A              bra.b   loc_FFF684E6  ; XREF OUT: 0xFFF684E6:loc_FFF684E6
loc_FFF684BE:
  ; XREF IN: 0xFFF684B8(Code_Near_Jump)
  FFF684BE  6101              cmp     #0, r1
  FFF684C0  12                beq.s   loc_FFF684CA  ; XREF OUT: 0xFFF684CA:loc_FFF684CA
  FFF684C1  6131              cmp     #3, r1
  FFF684C3  17                beq.s   loc_FFF684CA  ; XREF OUT: 0xFFF684CA:loc_FFF684CA
  FFF684C4  6141              cmp     #4, r1
  FFF684C6  200E              beq.b   loc_FFF684D4  ; XREF OUT: 0xFFF684D4:loc_FFF684D4
  FFF684C8  2E1E              bra.b   loc_FFF684E6  ; XREF OUT: 0xFFF684E6:loc_FFF684E6
loc_FFF684CA:
  ; XREF IN: 0xFFF684C0(Code_Near_Jump), 0xFFF684C3(Code_Near_Jump)
  FFF684CA  FB421E1C0100      mov.l   #byte_11C1E, r4  ; XREF OUT: 0x00011C1E:byte_11C1E
  FFF684D0  F84404            mov.b   #4, [r4]
  FFF684D3  0A                bra.s   loc_FFF684DD  ; XREF OUT: 0xFFF684DD:loc_FFF684DD
loc_FFF684D4:
  ; XREF IN: 0xFFF684C6(Code_Near_Jump)
  FFF684D4  FB421E1C0100      mov.l   #byte_11C1E, r4  ; XREF OUT: 0x00011C1E:byte_11C1E
  FFF684DA  F84405            mov.b   #5, [r4]
loc_FFF684DD:
  ; XREF IN: 0xFFF684D3(Code_Near_Jump)
  FFF684DD  FB32E3C30000      mov.l   #byte_C3E3, r3  ; XREF OUT: 0x0000C3E3:byte_C3E3
  FFF684E3  F83400            mov.b   #0, [r3]
loc_FFF684E6:
  ; XREF IN: 0xFFF68478(Code_Near_Jump), 0xFFF68480(Code_Near_Jump), 0xFFF6848C(Code_Near_Jump), 0xFFF68498(Code_Near_Jump), 0xFFF684A4(Code_Near_Jump), 0xFFF684B0(Code_Near_Jump), 0xFFF684BC(Code_Near_Jump), 0xFFF684C8(Code_Near_Jump)
  FFF684E6  FB22E6DA0000      mov.l   #byte_DAE6, r2  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF684EC  5825              movu.b  [r2], r5
  FFF684EE  6105              cmp     #0, r5
  FFF684F0  14                beq.s   loc_FFF684F4  ; XREF OUT: 0xFFF684F4:loc_FFF684F4
  FFF684F1  39C4DC            bsr.w   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
loc_FFF684F4:
  ; XREF IN: 0xFFF684F0(Code_Near_Jump)
  FFF684F4  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF684FA  5845              movu.b  [r4], r5
  FFF684FC  6135              cmp     #3, r5
  FFF684FE  2014              beq.b   loc_FFF68512  ; XREF OUT: 0xFFF68512:loc_FFF68512
  FFF68500  6145              cmp     #4, r5
  FFF68502  2010              beq.b   loc_FFF68512  ; XREF OUT: 0xFFF68512:loc_FFF68512
  FFF68504  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6850A  5845              movu.b  [r4], r5
  FFF6850C  6115              cmp     #1, r5
  FFF6850E  1C                bne.s   loc_FFF68512  ; XREF OUT: 0xFFF68512:loc_FFF68512
  FFF6850F  38A6DC            bra.w   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
loc_FFF68512:
  ; XREF IN: 0xFFF684FE(Code_Near_Jump), 0xFFF68502(Code_Near_Jump), 0xFFF6850E(Code_Near_Jump)
  FFF68512  02                rts
