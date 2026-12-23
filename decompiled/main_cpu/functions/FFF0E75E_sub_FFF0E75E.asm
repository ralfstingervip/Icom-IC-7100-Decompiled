; ============================================================================
; Function: sub_FFF0E75E
; Address:  0xFFF0E75E - 0xFFF0E7D4 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0EB0A (sub_FFF0EA34) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF0E82C (sub_FFF0E82C) [Code_Near_Call]
;   -> 0xFFF0E6DE (sub_FFF0E6DE) [Code_Near_Call]
;   -> 0xFFF6FF4C (sub_FFF6FF4C) [Code_Near_Call]
;   -> 0xFFF6CDD5 (sub_FFF6CDD5) [Code_Near_Call]
; ============================================================================

sub_FFF0E75E:
  ; XREF IN: 0xFFF0EB0A(Code_Near_Call)
  FFF0E75E  6E67              pushm   r6-r7
  FFF0E760  6040              sub     #4, sp
  FFF0E762  FBF2F68C0000      mov.l   #byte_8CF6, r15  ; XREF OUT: 0x00008CF6:byte_8CF6
  FFF0E768  58F5              movu.b  [r15], r5
  FFF0E76A  59F601            movu.b  1[r15], r6
  FFF0E76D  EF54              mov.l   r5, r4
  FFF0E76F  755510            cmp     #10h, r5
  FFF0E772  2304              bltu.b  loc_FFF0E776  ; XREF OUT: 0xFFF0E776:loc_FFF0E776
  FFF0E774  6604              mov.l   #0, r4
loc_FFF0E776:
  ; XREF IN: 0xFFF0E772(Code_Near_Jump)
  FFF0E776  755610            cmp     #10h, r6
  FFF0E779  2304              bltu.b  loc_FFF0E77D  ; XREF OUT: 0xFFF0E77D:loc_FFF0E77D
  FFF0E77B  6606              mov.l   #0, r6
loc_FFF0E77D:
  ; XREF IN: 0xFFF0E779(Code_Near_Jump)
  FFF0E77D  5B47              movu.b  r4, r7
  FFF0E77F  4767              cmp     r6, r7
  FFF0E781  2050              beq.b   loc_FFF0E7D1  ; XREF OUT: 0xFFF0E7D1:loc_FFF0E7D1
loc_FFF0E783:
  ; XREF IN: 0xFFF0E7C6(Code_Near_Jump)
  FFF0E783  FB42E68C0000      mov.l   #byte_8CE6, r4  ; XREF OUT: 0x00008CE6:byte_8CE6
  FFF0E789  FEC642            movu.b  [r6, r4], r2
  FFF0E78C  6601              mov.l   #0, r1
  FFF0E78E  C302              mov.b   r2, 4+var_4[sp]
  FFF0E790  399C00            bsr.w   sub_FFF0E82C  ; XREF OUT: 0xFFF0E82C:sub_FFF0E82C
  FFF0E793  5801              movu.b  4+var_4[sp], r1
  FFF0E795  6101              cmp     #0, r1
  FFF0E797  2022              beq.b   loc_FFF0E7B9  ; XREF OUT: 0xFFF0E7B9:loc_FFF0E7B9
  FFF0E799  0545FFFF          bsr.a   sub_FFF0E6DE  ; XREF OUT: 0xFFF0E6DE:sub_FFF0E6DE
  FFF0E79D  FBE2B3C20000      mov.l   #byte_C2B3, r14  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0E7A3  5AE57D01          movu.b  17Dh[r14], r5
  FFF0E7A7  6105              cmp     #0, r5
  FFF0E7A9  2010              beq.b   loc_FFF0E7B9  ; XREF OUT: 0xFFF0E7B9:loc_FFF0E7B9
  FFF0E7AB  05A11706          bsr.a   sub_FFF6FF4C  ; XREF OUT: 0xFFF6FF4C:sub_FFF6FF4C
  FFF0E7AF  6613              mov.l   #1, r3
  FFF0E7B1  EF01              mov.l   sp, r1
  FFF0E7B3  EF32              mov.l   r3, r2
  FFF0E7B5  0520E605          bsr.a   sub_FFF6CDD5  ; XREF OUT: 0xFFF6CDD5:sub_FFF6CDD5
loc_FFF0E7B9:
  ; XREF IN: 0xFFF0E797(Code_Near_Jump), 0xFFF0E7A9(Code_Near_Jump)
  FFF0E7B9  6216              add     #1, r6
  FFF0E7BB  5B66              movu.b  r6, r6
  FFF0E7BD  755610            cmp     #10h, r6
  FFF0E7C0  2304              bltu.b  loc_FFF0E7C4  ; XREF OUT: 0xFFF0E7C4:loc_FFF0E7C4
  FFF0E7C2  6606              mov.l   #0, r6
loc_FFF0E7C4:
  ; XREF IN: 0xFFF0E7C0(Code_Near_Jump)
  FFF0E7C4  4767              cmp     r6, r7
  FFF0E7C6  21BD              bne.b   loc_FFF0E783  ; XREF OUT: 0xFFF0E783:loc_FFF0E783
  FFF0E7C8  FBF2F68C0000      mov.l   #byte_8CF6, r15  ; XREF OUT: 0x00008CF6:byte_8CF6
  FFF0E7CE  C7F601            mov.b   r6, 1[r15]
loc_FFF0E7D1:
  ; XREF IN: 0xFFF0E781(Code_Near_Jump)
  FFF0E7D1  3F6703            rtsd    #0Ch, r6-r7
