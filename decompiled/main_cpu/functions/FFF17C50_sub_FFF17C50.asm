; ============================================================================
; Function: sub_FFF17C50
; Address:  0xFFF17C50 - 0xFFF17CE4 (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF17BAC (sub_FFF17B95) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF17B85 (sub_FFF17B85) [Code_Near_Call]
;   -> 0xFFF17CE4 (sub_FFF17CE4) [Code_Near_Call]
; ============================================================================

sub_FFF17C50:
  ; XREF IN: 0xFFF17BAC(Code_Near_Call)
  FFF17C50  6E6A              pushm   r6-r10
  FFF17C52  FB425BA80000      mov.l   #byte_A85B, r4  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF17C58  EF16              mov.l   r1, r6
  FFF17C5A  5841              movu.b  [r4], r1
  FFF17C5C  754946            mov.l   #46h, r9 ; 'F'
  FFF17C5F  3926FF            bsr.w   sub_FFF17B85  ; XREF OUT: 0xFFF17B85:sub_FFF17B85
  FFF17C62  EF1A              mov.l   r1, r10
  FFF17C64  711145            add     #45h, r1, r1 ; 'E'
loc_FFF17C67:
  ; XREF IN: 0xFFF17C76(Code_Near_Jump)
  FFF17C67  5815              movu.b  [r1], r5
  FFF17C69  755520            cmp     #20h, r5 ; ' '
  FFF17C6C  210C              bne.b   loc_FFF17C78  ; XREF OUT: 0xFFF17C78:loc_FFF17C78
  FFF17C6E  6019              sub     #1, r9
  FFF17C70  5B99              movu.b  r9, r9
  FFF17C72  6011              sub     #1, r1
  FFF17C74  6109              cmp     #0, r9
  FFF17C76  21F1              bne.b   loc_FFF17C67  ; XREF OUT: 0xFFF17C67:loc_FFF17C67
loc_FFF17C78:
  ; XREF IN: 0xFFF17C6C(Code_Near_Jump)
  FFF17C78  6109              cmp     #0, r9
  FFF17C7A  FCDB51            scne.l  r5
  FFF17C7D  715800            add     #0, r5, r8
  FFF17C80  205F              beq.b   loc_FFF17CDF  ; XREF OUT: 0xFFF17CDF:loc_FFF17CDF
  FFF17C82  5B66              movu.b  r6, r6
  FFF17C84  6106              cmp     #0, r6
  FFF17C86  2159              bne.b   loc_FFF17CDF  ; XREF OUT: 0xFFF17CDF:loc_FFF17CDF
  FFF17C88  FB425BA80000      mov.l   #byte_A85B, r4  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF17C8E  5844              movu.b  [r4], r4
  FFF17C90  FB3259A80000      mov.l   #byte_A859, r3  ; XREF OUT: 0x0000A859:byte_A859
  FFF17C96  FB72B6A80000      mov.l   #byte_A8B6, r7  ; XREF OUT: 0x0000A8B6:byte_A8B6
  FFF17C9C  EF96              mov.l   r9, r6
  FFF17C9E  4434              cmp     [r3], r4
  FFF17CA0  2123              bne.b   loc_FFF17CC3  ; XREF OUT: 0xFFF17CC3:loc_FFF17CC3
  FFF17CA2  FB525AA80000      mov.l   #byte_A85A, r5  ; XREF OUT: 0x0000A85A:byte_A85A
  FFF17CA8  5853              movu.b  [r5], r3
  FFF17CAA  EFA2              mov.l   r10, r2
  FFF17CAC  EF71              mov.l   r7, r1
  FFF17CAE  EF36              mov.l   r3, r6
  FFF17CB0  7F8F              smovf
  FFF17CB2  FF2176            add     r7, r6, r1
  FFF17CB5  392F00            bsr.w   sub_FFF17CE4  ; XREF OUT: 0xFFF17CE4:sub_FFF17CE4
  FFF17CB8  EF17              mov.l   r1, r7
  FFF17CBA  4B6A              add     r6, r10
  FFF17CBC  FF0669            sub     r6, r9, r6
  FFF17CBF  621A              add     #1, r10
  FFF17CC1  6016              sub     #1, r6
loc_FFF17CC3:
  ; XREF IN: 0xFFF17CA0(Code_Near_Jump)
  FFF17CC3  5B66              movu.b  r6, r6
  FFF17CC5  EFA2              mov.l   r10, r2
  FFF17CC7  EF71              mov.l   r7, r1
  FFF17CC9  EF63              mov.l   r6, r3
  FFF17CCB  7F8F              smovf
  FFF17CCD  4B67              add     r6, r7
  FFF17CCF  FBF2B6A80000      mov.l   #byte_A8B6, r15  ; XREF OUT: 0x0000A8B6:byte_A8B6
  FFF17CD5  43F7              sub     r15, r7
  FFF17CD7  FB425DA80000      mov.l   #byte_A85D, r4  ; XREF OUT: 0x0000A85D:byte_A85D
  FFF17CDD  C347              mov.b   r7, [r4]
loc_FFF17CDF:
  ; XREF IN: 0xFFF17C80(Code_Near_Jump), 0xFFF17C86(Code_Near_Jump)
  FFF17CDF  EF81              mov.l   r8, r1
  FFF17CE1  3F6A05            rtsd    #14h, r6-r10
