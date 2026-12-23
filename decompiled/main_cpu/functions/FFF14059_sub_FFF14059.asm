; ============================================================================
; Function: sub_FFF14059
; Address:  0xFFF14059 - 0xFFF140A9 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF13FBF (sub_FFF13F93) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF13F83 (sub_FFF13F83) [Code_Near_Call]
; ============================================================================

sub_FFF14059:
  ; XREF IN: 0xFFF13FBF(Code_Near_Call)
  FFF14059  6E68              pushm   r6-r8
  FFF1405B  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF14061  EF18              mov.l   r1, r8
  FFF14063  59513D            movu.b  3Dh[r5], r1
  FFF14066  754618            mov.l   #18h, r6
  FFF14069  391AFF            bsr.w   sub_FFF13F83  ; XREF OUT: 0xFFF13F83:sub_FFF13F83
  FFF1406C  EF12              mov.l   r1, r2
  FFF1406E  711117            add     #17h, r1, r1
loc_FFF14071:
  ; XREF IN: 0xFFF14080(Code_Near_Jump)
  FFF14071  5815              movu.b  [r1], r5
  FFF14073  7555FF            cmp     #-1, r5
  FFF14076  210C              bne.b   loc_FFF14082  ; XREF OUT: 0xFFF14082:loc_FFF14082
  FFF14078  6016              sub     #1, r6
  FFF1407A  5B66              movu.b  r6, r6
  FFF1407C  6011              sub     #1, r1
  FFF1407E  6106              cmp     #0, r6
  FFF14080  21F1              bne.b   loc_FFF14071  ; XREF OUT: 0xFFF14071:loc_FFF14071
loc_FFF14082:
  ; XREF IN: 0xFFF14076(Code_Near_Jump)
  FFF14082  6106              cmp     #0, r6
  FFF14084  FCDB51            scne.l  r5
  FFF14087  715700            add     #0, r5, r7
  FFF1408A  201A              beq.b   loc_FFF140A4  ; XREF OUT: 0xFFF140A4:loc_FFF140A4
  FFF1408C  5B88              movu.b  r8, r8
  FFF1408E  6108              cmp     #0, r8
  FFF14090  2114              bne.b   loc_FFF140A4  ; XREF OUT: 0xFFF140A4:loc_FFF140A4
  FFF14092  FB12998D0000      mov.l   #byte_8D99, r1  ; XREF OUT: 0x00008D99:byte_8D99
  FFF14098  EF63              mov.l   r6, r3
  FFF1409A  7F8F              smovf
  FFF1409C  FB42968D0000      mov.l   #byte_8D96, r4  ; XREF OUT: 0x00008D96:byte_8D96
  FFF140A2  C346              mov.b   r6, [r4]
loc_FFF140A4:
  ; XREF IN: 0xFFF1408A(Code_Near_Jump), 0xFFF14090(Code_Near_Jump)
  FFF140A4  EF71              mov.l   r7, r1
  FFF140A6  3F6803            rtsd    #0Ch, r6-r8
