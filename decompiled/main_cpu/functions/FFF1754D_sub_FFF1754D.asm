; ============================================================================
; Function: sub_FFF1754D
; Address:  0xFFF1754D - 0xFFF175AE (size=97 bytes, chunks=1)
; Callers (52):
;   <- 0xFFF04A88 (sub_FFF04A69) [Code_Near_Call]
;   <- 0xFFF04AE2 (sub_FFF04A69) [Code_Near_Call]
;   <- 0xFFF05495 (sub_FFF05483) [Code_Near_Jump]
;   <- 0xFFF069C7 (sub_FFF0698B) [Code_Near_Call]
;   <- 0xFFF06A1E (sub_FFF0698B) [Code_Near_Call]
;   <- 0xFFF06B3D (sub_FFF06AB2) [Code_Near_Call]
;   <- 0xFFF08AF1 (sub_FFF08AAF) [Code_Near_Call]
;   <- 0xFFF0C5FD (sub_FFF0C488) [Code_Near_Call]
;   <- 0xFFF0C732 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0D4DB (sub_FFF0D4CA) [Code_Near_Call]
;   <- 0xFFF0D4F2 (sub_FFF0D4CA) [Code_Near_Call]
;   <- 0xFFF0D5BE (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF0D5CE (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF0D61E (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF0D633 (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF0D648 (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF0D719 (sub_FFF0D705) [Code_Near_Call]
;   <- 0xFFF0D793 (sub_FFF0D778) [Code_Near_Call]
;   <- 0xFFF0DF59 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF14514 (sub_FFF14477) [Code_Near_Call]
;   <- 0xFFF181B5 (sub_FFF1811E) [Code_Near_Call]
;   <- 0xFFF181E0 (sub_FFF1811E) [Code_Near_Call]
;   <- 0xFFF1D4A2 (sub_FFF1D47D) [Code_Near_Jump]
;   <- 0xFFF1D4B9 (sub_FFF1D4A7) [Code_Near_Jump]
;   <- 0xFFF1D4CF (sub_FFF1D4BD) [Code_Near_Jump]
;   <- 0xFFF1D4E7 (sub_FFF1D4D3) [Code_Near_Jump]
;   <- 0xFFF1D4FD (sub_FFF1D4EB) [Code_Near_Jump]
;   <- 0xFFF1D512 (sub_FFF1D501) [Code_Near_Jump]
;   <- 0xFFF1D527 (sub_FFF1D516) [Code_Near_Jump]
;   <- 0xFFF1D53D (sub_FFF1D52B) [Code_Near_Jump]
;   <- 0xFFF2933C (sub_FFF29306) [Code_Near_Call]
;   <- 0xFFF2A5C4 (sub_FFF2A5A1) [Code_Near_Call]
;   <- 0xFFF2A5E7 (sub_FFF2A5A1) [Code_Near_Call]
;   <- 0xFFF2AEB5 (sub_FFF2AE7B) [Code_Near_Call]
;   <- 0xFFF2B236 (sub_FFF2B1FC) [Code_Near_Call]
;   <- 0xFFF3E2F7 (sub_FFF3E2CF) [Code_Near_Call]
;   <- 0xFFF3E8AD (sub_FFF3E87B) [Code_Near_Jump]
;   <- 0xFFF3FB9C (sub_FFF0D49E) [Code_Near_Call]
;   <- 0xFFF3FBA6 (sub_FFF0D49E) [Code_Near_Call]
;   <- 0xFFF3FBB1 (sub_FFF0D49E) [Code_Near_Call]
;   <- 0xFFF3FC32 (sub_FFF0D4A6) [Code_Near_Call]
;   <- 0xFFF3FCA2 (sub_FFF0D4AC) [Code_Near_Call]
;   <- 0xFFF3FD06 (sub_FFF0D4B4) [Code_Near_Call]
;   <- 0xFFF449CA (sub_FFF449B5) [Code_Near_Call]
;   <- 0xFFF4DF42 (sub_FFF4DF2A) [Code_Near_Jump]
;   <- 0xFFF4E643 (sub_FFF4E5F4) [Code_Near_Call]
;   <- 0xFFF4EEE1 (sub_FFF4EECD) [Code_Near_Jump]
;   <- 0xFFF50977 (sub_FFF50960) [Code_Near_Jump]
;   <- 0xFFF524DC (sub_FFF52433) [Code_Near_Call]
;   <- 0xFFF5253D (sub_FFF52433) [Code_Near_Call]
;   ... (2 more callers)
; Callees (4):
;   -> 0xFFF020A0 (sub_FFF020A0) [Code_Near_Call]
;   -> 0xFFF022D5 (sub_FFF022D5) [Code_Near_Call]
;   -> 0xFFF1760E (sub_FFF1760E) [Code_Near_Call]
;   -> 0xFFF0213E (sub_FFF0213E) [Code_Near_Call]
; ============================================================================

sub_FFF1754D:
  ; XREF IN: 0xFFF04A88(Code_Near_Call), 0xFFF04AE2(Code_Near_Call), 0xFFF05495(Code_Near_Jump), 0xFFF069C7(Code_Near_Call), 0xFFF06A1E(Code_Near_Call), 0xFFF06B3D(Code_Near_Call), 0xFFF08AF1(Code_Near_Call), 0xFFF0C5FD(Code_Near_Call), ... (+45)
  FFF1754D  6E69              pushm   r6-r9
  FFF1754F  EF38              mov.l   r3, r8
  FFF17551  EF29              mov.l   r2, r9
  FFF17553  EF17              mov.l   r1, r7
loc_FFF17555:
  ; XREF IN: 0xFFF1759A(Code_Near_Jump)
  FFF17555  FD9076            shlr    #10h, r7, r6
loc_FFF17558:
  ; XREF IN: 0xFFF1756D(Code_Near_Jump)
  FFF17558  5F66              movu.w  r6, r6
  FFF1755A  0546ABFE          bsr.a   sub_FFF020A0  ; XREF OUT: 0xFFF020A0:sub_FFF020A0
  FFF1755E  7541A0            mov.l   #-60h, r1
  FFF17561  6106              cmp     #0, r6
  FFF17563  14                beq.s   loc_FFF17567  ; XREF OUT: 0xFFF17567:loc_FFF17567
  FFF17564  7541A2            mov.l   #-5Eh, r1
loc_FFF17567:
  ; XREF IN: 0xFFF17563(Code_Near_Jump)
  FFF17567  056EADFE          bsr.a   sub_FFF022D5  ; XREF OUT: 0xFFF022D5:sub_FFF022D5
  FFF1756B  6101              cmp     #0, r1
  FFF1756D  21EB              bne.b   loc_FFF17558  ; XREF OUT: 0xFFF17558:loc_FFF17558
  FFF1756F  5F71              movu.w  r7, r1
  FFF17571  399D00            bsr.w   sub_FFF1760E  ; XREF OUT: 0xFFF1760E:sub_FFF1760E
  FFF17574  711600            add     #0, r1, r6
  FFF17577  2125              bne.b   loc_FFF1759C  ; XREF OUT: 0xFFF1759C:loc_FFF1759C
loc_FFF17579:
  ; XREF IN: 0xFFF1758E(Code_Near_Jump)
  FFF17579  FD3891            movu.b  [r9+], r1
  FFF1757C  0559ADFE          bsr.a   sub_FFF022D5  ; XREF OUT: 0xFFF022D5:sub_FFF022D5
  FFF17580  711600            add     #0, r1, r6
  FFF17583  210D              bne.b   loc_FFF17590  ; XREF OUT: 0xFFF17590:loc_FFF17590
  FFF17585  6217              add     #1, r7
  FFF17587  6018              sub     #1, r8
  FFF17589  17                beq.s   loc_FFF17590  ; XREF OUT: 0xFFF17590:loc_FFF17590
  FFF1758A  5B75              movu.b  r7, r5
  FFF1758C  6105              cmp     #0, r5
  FFF1758E  21EB              bne.b   loc_FFF17579  ; XREF OUT: 0xFFF17579:loc_FFF17579
loc_FFF17590:
  ; XREF IN: 0xFFF17583(Code_Near_Jump), 0xFFF17589(Code_Near_Jump)
  FFF17590  6106              cmp     #0, r6
  FFF17592  1A                bne.s   loc_FFF1759C  ; XREF OUT: 0xFFF1759C:loc_FFF1759C
  FFF17593  6108              cmp     #0, r8
  FFF17595  17                beq.s   loc_FFF1759C  ; XREF OUT: 0xFFF1759C:loc_FFF1759C
  FFF17596  05A8ABFE          bsr.a   sub_FFF0213E  ; XREF OUT: 0xFFF0213E:sub_FFF0213E
  FFF1759A  2EBB              bra.b   loc_FFF17555  ; XREF OUT: 0xFFF17555:loc_FFF17555
loc_FFF1759C:
  ; XREF IN: 0xFFF17577(Code_Near_Jump), 0xFFF17592(Code_Near_Jump), 0xFFF17595(Code_Near_Jump)
  FFF1759C  05A2ABFE          bsr.a   sub_FFF0213E  ; XREF OUT: 0xFFF0213E:sub_FFF0213E
  FFF175A0  FB5228DA0000      mov.l   #byte_DA28, r5  ; XREF OUT: 0x0000DA28:byte_DA28
  FFF175A6  F85405            mov.b   #5, [r5]
  FFF175A9  EF61              mov.l   r6, r1
  FFF175AB  3F6904            rtsd    #10h, r6-r9
