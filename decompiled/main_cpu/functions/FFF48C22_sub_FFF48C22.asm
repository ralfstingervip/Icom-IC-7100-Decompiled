; ============================================================================
; Function: sub_FFF48C22
; Address:  0xFFF48C22 - 0xFFF48C65 (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF48E51 (sub_FFF48E07) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF48A73 (sub_FFF48A73) [Code_Near_Call]
; ============================================================================

sub_FFF48C22:
  ; XREF IN: 0xFFF48E51(Code_Near_Call)
  FFF48C22  6E68              pushm   r6-r8
  FFF48C24  6040              sub     #4, sp
  FFF48C26  EF26              mov.l   r2, r6
  FFF48C28  EF17              mov.l   r1, r7
  FFF48C2A  EF21              mov.l   r2, r1
  FFF48C2C  5B32              movu.b  r3, r2
  FFF48C2E  39F9F9            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF48C31  7551FF            cmp     #-1, r1
  FFF48C34  202E              beq.b   loc_FFF48C62  ; XREF OUT: 0xFFF48C62:loc_FFF48C62
  FFF48C36  6211              add     #1, r1
  FFF48C38  4B16              add     r1, r6
  FFF48C3A  66C8              mov.l   #0Ch, r8
loc_FFF48C3C:
  ; XREF IN: 0xFFF48C60(Code_Near_Jump)
  FFF48C3C  5865              movu.b  [r6], r5
  FFF48C3E  75552C            cmp     #2Ch, r5 ; ','
  FFF48C41  1D                bne.s   loc_FFF48C46  ; XREF OUT: 0xFFF48C46:loc_FFF48C46
  FFF48C42  6216              add     #1, r6
  FFF48C44  2E1A              bra.b   loc_FFF48C5E  ; XREF OUT: 0xFFF48C5E:loc_FFF48C5E
loc_FFF48C46:
  ; XREF IN: 0xFFF48C41(Code_Near_Jump)
  FFF48C46  EF01              mov.l   sp, r1
  FFF48C48  754363            mov.l   #63h, r3 ; 'c'
  FFF48C4B  EF62              mov.l   r6, r2
  FFF48C4D  3926FE            bsr.w   sub_FFF48A73  ; XREF OUT: 0xFFF48A73:sub_FFF48A73
  FFF48C50  7701FFFF00        cmp     #0FFFFh, r1
  FFF48C55  200D              beq.b   loc_FFF48C62  ; XREF OUT: 0xFFF48C62:loc_FFF48C62
  FFF48C57  5C05              movu.w  4+var_4[sp], r5
  FFF48C59  4B16              add     r1, r6
  FFF48C5B  FD2075            mov.b   r5, [r7+]
loc_FFF48C5E:
  ; XREF IN: 0xFFF48C44(Code_Near_Jump)
  FFF48C5E  6018              sub     #1, r8
  FFF48C60  21DC              bne.b   loc_FFF48C3C  ; XREF OUT: 0xFFF48C3C:loc_FFF48C3C
loc_FFF48C62:
  ; XREF IN: 0xFFF48C34(Code_Near_Jump), 0xFFF48C55(Code_Near_Jump)
  FFF48C62  3F6804            rtsd    #10h, r6-r8
