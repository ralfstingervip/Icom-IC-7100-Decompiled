; ============================================================================
; Function: sub_FFF36857
; Address:  0xFFF36857 - 0xFFF368A8 (size=81 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF383A1 (sub_FFF3837A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2AC55 (sub_FFF2AC55) [Code_Near_Call]
; ============================================================================

sub_FFF36857:
  ; XREF IN: 0xFFF383A1(Code_Near_Call)
  FFF36857  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF3685D  F05F              bclr    #7, [r5].b
  FFF3685F  F05E              bclr    #6, [r5].b
  FFF36861  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF36867  F5564A            btst    #6, 4Ah[r5].b
  FFF3686A  200E              beq.b   loc_FFF36878  ; XREF OUT: 0xFFF36878:loc_FFF36878
  FFF3686C  F5554A            btst    #5, 4Ah[r5].b
  FFF3686F  FCDB22            scgeu.l r2
  FFF36872  6601              mov.l   #0, r1
  FFF36874  05E143FF          bsr.a   sub_FFF2AC55  ; XREF OUT: 0xFFF2AC55:sub_FFF2AC55
loc_FFF36878:
  ; XREF IN: 0xFFF3686A(Code_Near_Jump)
  FFF36878  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3687E  5A45B105          movu.b  5B1h[r4], r5
  FFF36882  6613              mov.l   #1, r3
  FFF36884  6105              cmp     #0, r5
  FFF36886  13                beq.s   loc_FFF36889  ; XREF OUT: 0xFFF36889:loc_FFF36889
  FFF36887  6623              mov.l   #2, r3
loc_FFF36889:
  ; XREF IN: 0xFFF36886(Code_Near_Jump)
  FFF36889  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3688F  592434            movu.b  34h[r2], r4
  FFF36892  6433              and     #3, r3
  FFF36894  75243F            and     #3Fh, r4 ; '?'
  FFF36897  6C63              shll    #6, r3
  FFF36899  5734              or      r3, r4
  FFF3689B  C72434            mov.b   r4, 34h[r2]
  FFF3689E  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF368A4  3C5200            mov.b   #0, 2[r5]
  FFF368A7  02                rts
