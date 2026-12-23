; ============================================================================
; Function: sub_11815F20
; Address:  0x11815F20 - 0x11815F40 (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0x11804F90 (sub_11804F74) [Code_Near_Call]
;   <- 0x11809490 (sub_11809470) [Code_Near_Call]
;   <- 0x11815F40 (sub_11815F40) [Code_Near_Jump]
; Callees (1):
;   -> 0x11814600 (sub_11814600) [Code_Near_Jump]
; ============================================================================

sub_11815F20:
  ; XREF IN: 0x11804F90(Code_Near_Call), 0x11809490(Code_Near_Call), 0x11815F40(Code_Near_Jump)
  11815F20  D80F1000                  MV      .L1    A4, A0
  11815F24  900200D0            [!A0] B       .S1    loc_11815F34  ; XREF OUT: 0x11815F34:loc_11815F34
  11815F28  10DCFCCF            [A0]  B       .S1    sub_11814600  ; XREF OUT: 0x11814600:sub_11814600
  11815F2C  62638CD0            [!A0] BNOP    .S2    B3, 3
  11815F30  00000000                  NOP
loc_11815F34:
  ; XREF IN: 0x11815F24(Code_Near_Jump)
  11815F34  00200000                  NOP            2
  11815F38  00000000                  NOP
  11815F3C  00000000                  NOP
