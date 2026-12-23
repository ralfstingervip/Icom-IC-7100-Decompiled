; ============================================================================
; Function: sub_FFF2AB29
; Address:  0xFFF2AB29 - 0xFFF2AB6F (size=70 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2CE0B (sub_FFF2CDF0) [Code_Near_Call]
;   <- 0xFFF2CE19 (sub_FFF2CDF0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2AF57 (sub_FFF2AF57) [Code_Near_Call]
;   -> 0xFFF2AF85 (sub_FFF2AF85) [Code_Near_Call]
;   -> 0xFFF2B010 (sub_FFF2B010) [Code_Near_Call]
; ============================================================================

sub_FFF2AB29:
  ; XREF IN: 0xFFF2CE0B(Code_Near_Call), 0xFFF2CE19(Code_Near_Call)
  FFF2AB29  6E68              pushm   r6-r8
  FFF2AB2B  5B18              movu.b  r1, r8
  FFF2AB2D  EF26              mov.l   r2, r6
  FFF2AB2F  EF37              mov.l   r3, r7
  FFF2AB31  755864            cmp     #64h, r8 ; 'd'
  FFF2AB34  2836              bge.b   loc_FFF2AB6A  ; XREF OUT: 0xFFF2AB6A:loc_FFF2AB6A
  FFF2AB36  EF81              mov.l   r8, r1
  FFF2AB38  391F04            bsr.w   sub_FFF2AF57  ; XREF OUT: 0xFFF2AF57:sub_FFF2AF57
  FFF2AB3B  6101              cmp     #0, r1
  FFF2AB3D  212D              bne.b   loc_FFF2AB6A  ; XREF OUT: 0xFFF2AB6A:loc_FFF2AB6A
  FFF2AB3F  5B77              movu.b  r7, r7
  FFF2AB41  6107              cmp     #0, r7
  FFF2AB43  2122              bne.b   loc_FFF2AB65  ; XREF OUT: 0xFFF2AB65:loc_FFF2AB65
  FFF2AB45  5B66              movu.b  r6, r6
  FFF2AB47  6126              cmp     #2, r6
  FFF2AB49  210D              bne.b   loc_FFF2AB56  ; XREF OUT: 0xFFF2AB56:loc_FFF2AB56
  FFF2AB4B  EF81              mov.l   r8, r1
  FFF2AB4D  393804            bsr.w   sub_FFF2AF85  ; XREF OUT: 0xFFF2AF85:sub_FFF2AF85
  FFF2AB50  FD74D101          xor     #1, r1
  FFF2AB54  EF16              mov.l   r1, r6
loc_FFF2AB56:
  ; XREF IN: 0xFFF2AB49(Code_Near_Jump)
  FFF2AB56  EF81              mov.l   r8, r1
  FFF2AB58  5B62              movu.b  r6, r2
  FFF2AB5A  39B604            bsr.w   sub_FFF2B010  ; XREF OUT: 0xFFF2B010:sub_FFF2B010
  FFF2AB5D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2AB63  F054              bset    #4, [r5].b
loc_FFF2AB65:
  ; XREF IN: 0xFFF2AB43(Code_Near_Jump)
  FFF2AB65  6601              mov.l   #0, r1
  FFF2AB67  3F6803            rtsd    #0Ch, r6-r8
loc_FFF2AB6A:
  ; XREF IN: 0xFFF2AB34(Code_Near_Jump), 0xFFF2AB3D(Code_Near_Jump)
  FFF2AB6A  6611              mov.l   #1, r1
  FFF2AB6C  3F6803            rtsd    #0Ch, r6-r8
