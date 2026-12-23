; ============================================================================
; Function: sub_FFF7A9FF
; Address:  0xFFF7A9FF - 0xFFF7AA96 (size=151 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF71FC6 (sub_FFF71F74) [Code_Near_Call]
;   <- 0xFFF7A8FD (sub_FFF7A898) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7A9AC (sub_FFF7A9AC) [Code_Near_Call]
;   -> 0xFFF7A90C (sub_FFF7A90C) [Code_Near_Call]
; ============================================================================

sub_FFF7A9FF:
  ; XREF IN: 0xFFF71FC6(Code_Near_Call), 0xFFF7A8FD(Code_Near_Call)
  FFF7A9FF  6E67              pushm   r6-r7
  FFF7AA01  FBF2042C0000      mov.l   #byte_2C04, r15  ; XREF OUT: 0x00002C04:byte_2C04
  FFF7AA07  ECF5              mov.l   [r15], r5
  FFF7AA09  EF16              mov.l   r1, r6
  FFF7AA0B  6105              cmp     #0, r5
  FFF7AA0D  2805              bge.b   loc_FFF7AA12  ; XREF OUT: 0xFFF7AA12:loc_FFF7AA12
  FFF7AA0F  399DFF            bsr.w   sub_FFF7A9AC  ; XREF OUT: 0xFFF7A9AC:sub_FFF7A9AC
loc_FFF7AA12:
  ; XREF IN: 0xFFF7AA0D(Code_Near_Jump)
  FFF7AA12  FB72002C0000      mov.l   #byte_2C00, r7  ; XREF OUT: 0x00002C00:byte_2C00
  FFF7AA18  EC74              mov.l   [r7], r4
  FFF7AA1A  98E9              mov.w   6[r6], r1
  FFF7AA1C  7145BA            add     #-46h, r4, r5
  FFF7AA1F  4751              cmp     r5, r1
  FFF7AA21  296F              blt.b   loc_FFF7AA90  ; XREF OUT: 0xFFF7AA90:loc_FFF7AA90
  FFF7AA23  714546            add     #46h, r4, r5 ; 'F'
  FFF7AA26  4751              cmp     r5, r1
  FFF7AA28  2A68              bgt.b   loc_FFF7AA90  ; XREF OUT: 0xFFF7AA90:loc_FFF7AA90
  FFF7AA2A  5865              movu.b  [r6], r5
  FFF7AA2C  75553C            cmp     #3Ch, r5 ; '<'
  FFF7AA2F  2861              bge.b   loc_FFF7AA90  ; XREF OUT: 0xFFF7AA90:loc_FFF7AA90
  FFF7AA31  B06D              movu.b  1[r6], r5
  FFF7AA33  75553C            cmp     #3Ch, r5 ; '<'
  FFF7AA36  285A              bge.b   loc_FFF7AA90  ; XREF OUT: 0xFFF7AA90:loc_FFF7AA90
  FFF7AA38  B0E5              movu.b  2[r6], r5
  FFF7AA3A  755518            cmp     #18h, r5
  FFF7AA3D  2853              bge.b   loc_FFF7AA90  ; XREF OUT: 0xFFF7AA90:loc_FFF7AA90
  FFF7AA3F  B0EB              movu.b  3[r6], r3
  FFF7AA41  B162              movu.b  4[r6], r2
  FFF7AA43  39C9FE            bsr.w   sub_FFF7A90C  ; XREF OUT: 0xFFF7A90C:sub_FFF7A90C
  FFF7AA46  7501FF            cmp     #-1, r1
  FFF7AA49  2047              beq.b   loc_FFF7AA90  ; XREF OUT: 0xFFF7AA90:loc_FFF7AA90
  FFF7AA4B  FBF2042C0000      mov.l   #byte_2C04, r15  ; XREF OUT: 0x00002C04:byte_2C04
  FFF7AA51  ECF5              mov.l   [r15], r5
  FFF7AA53  EC72              mov.l   [r7], r2
  FFF7AA55  FF0451            sub     r5, r1, r4
  FFF7AA58  B0E5              movu.b  2[r6], r5
  FFF7AA5A  7714805101        mul     #15180h, r4
  FFF7AA5F  7615100E          mul     #0E10h, r5
  FFF7AA63  4B54              add     r5, r4
  FFF7AA65  B06D              movu.b  1[r6], r5
  FFF7AA67  75153C            mul     #3Ch, r5 ; '<'
  FFF7AA6A  4B54              add     r5, r4
  FFF7AA6C  4864              add     [r6], r4
  FFF7AA6E  FB52082C0000      mov.l   #byte_2C08, r5  ; XREF OUT: 0x00002C08:byte_2C08
  FFF7AA74  EC53              mov.l   [r5], r3
  FFF7AA76  FF0134            sub     r3, r4, r1
  FFF7AA79  98EC              mov.w   6[r6], r4
  FFF7AA7B  4724              cmp     r2, r4
  FFF7AA7D  2909              blt.b   loc_FFF7AA86  ; XREF OUT: 0xFFF7AA86:loc_FFF7AA86
  FFF7AA7F  FC0735            neg     r3, r5
  FFF7AA82  4751              cmp     r5, r1
  FFF7AA84  290C              blt.b   loc_FFF7AA90  ; XREF OUT: 0xFFF7AA90:loc_FFF7AA90
loc_FFF7AA86:
  ; XREF IN: 0xFFF7AA7D(Code_Near_Jump)
  FFF7AA86  4724              cmp     r2, r4
  FFF7AA88  280B              bge.b   loc_FFF7AA93  ; XREF OUT: 0xFFF7AA93:loc_FFF7AA93
  FFF7AA8A  7E13              neg     r3
  FFF7AA8C  4731              cmp     r3, r1
  FFF7AA8E  2905              blt.b   loc_FFF7AA93  ; XREF OUT: 0xFFF7AA93:loc_FFF7AA93
loc_FFF7AA90:
  ; XREF IN: 0xFFF7AA21(Code_Near_Jump), 0xFFF7AA28(Code_Near_Jump), 0xFFF7AA2F(Code_Near_Jump), 0xFFF7AA36(Code_Near_Jump), 0xFFF7AA3D(Code_Near_Jump), 0xFFF7AA49(Code_Near_Jump), 0xFFF7AA84(Code_Near_Jump)
  FFF7AA90  FB16FF            mov.l   #-1, r1
loc_FFF7AA93:
  ; XREF IN: 0xFFF7AA88(Code_Near_Jump), 0xFFF7AA8E(Code_Near_Jump)
  FFF7AA93  3F6702            rtsd    #8, r6-r7
