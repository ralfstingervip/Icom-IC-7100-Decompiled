; ============================================================================
; Function: sub_FFF20C9D
; Address:  0xFFF20C9D - 0xFFF20CDB (size=62 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF20D66 (sub_FFF20CDB) [Code_Near_Jump]
;   <- 0xFFF20DB6 (sub_FFF20DEC) [Code_Near_Call]
;   <- 0xFFF29007 (sub_FFF28FBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
; ============================================================================

sub_FFF20C9D:
  ; XREF IN: 0xFFF20D66(Code_Near_Jump), 0xFFF20DB6(Code_Near_Call), 0xFFF29007(Code_Near_Call)
  FFF20C9D  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF20CA3  F453              btst    #3, [r5].b
  FFF20CA5  FCDB42            scgeu.l r4
  FFF20CA8  5B11              movu.b  r1, r1
  FFF20CAA  4714              cmp     r1, r4
  FFF20CAC  202E              beq.b   loc_FFF20CDA  ; XREF OUT: 0xFFF20CDA:loc_FFF20CDA
  FFF20CAE  7C04              btst    #0, r4
  FFF20CB0  FCEC53            bmltu   #3, [r5].b
  FFF20CB3  6101              cmp     #0, r1
  FFF20CB5  200C              beq.b   loc_FFF20CC1  ; XREF OUT: 0xFFF20CC1:loc_FFF20CC1
  FFF20CB7  6602              mov.l   #0, r2
  FFF20CB9  6641              mov.l   #4, r1
  FFF20CBB  05244200          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF20CBF  2E11              bra.b   loc_FFF20CD0  ; XREF OUT: 0xFFF20CD0:loc_FFF20CD0
loc_FFF20CC1:
  ; XREF IN: 0xFFF20CB5(Code_Near_Jump)
  FFF20CC1  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF20CC7  5845              movu.b  [r4], r5
  FFF20CC9  6145              cmp     #4, r5
  FFF20CCB  1D                bne.s   loc_FFF20CD0  ; XREF OUT: 0xFFF20CD0:loc_FFF20CD0
  FFF20CCC  05614200          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF20CD0:
  ; XREF IN: 0xFFF20CBF(Code_Near_Jump), 0xFFF20CCB(Code_Near_Jump)
  FFF20CD0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20CD6  F056              bset    #6, [r5].b
  FFF20CD8  F054              bset    #4, [r5].b
loc_FFF20CDA:
  ; XREF IN: 0xFFF20CAC(Code_Near_Jump)
  FFF20CDA  02                rts
