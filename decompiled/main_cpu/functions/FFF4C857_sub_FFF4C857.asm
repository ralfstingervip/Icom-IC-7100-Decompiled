; ============================================================================
; Function: sub_FFF4C857
; Address:  0xFFF4C857 - 0xFFF4C909 (size=178 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF317FA (sub_FFF317E5) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4D1A2 (sub_FFF4D1A2) [Code_Near_Call]
;   -> 0xFFF4D1B1 (sub_FFF4D1B1) [Code_Near_Call]
;   -> 0xFFF4D1BD (sub_FFF4D1BD) [Code_Near_Call]
;   -> 0xFFF2FB0D (sub_FFF2FB0D) [Code_Near_Call]
; ============================================================================

sub_FFF4C857:
  ; XREF IN: 0xFFF317FA(Code_Near_Call)
  FFF4C857  6E6D              pushm   r6-r13
  FFF4C859  6080              sub     #8, sp
  FFF4C85B  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF4C861  FB22BD3A0000      mov.l   #byte_3ABD, r2  ; XREF OUT: 0x00003ABD:byte_3ABD
  FFF4C867  754340            mov.l   #40h, r3 ; '@'
  FFF4C86A  7F8F              smovf
  FFF4C86C  FB1244090000      mov.l   #byte_944, r1  ; XREF OUT: 0x00000944:byte_944
  FFF4C872  FB22FD3A0000      mov.l   #byte_3AFD, r2  ; XREF OUT: 0x00003AFD:byte_3AFD
  FFF4C878  754320            mov.l   #20h, r3 ; ' '
  FFF4C87B  7F8F              smovf
  FFF4C87D  EF0D              mov.l   sp, r13
  FFF4C87F  664C              mov.l   #4, r12
  FFF4C881  FB62B93A0000      mov.l   #byte_3AB9, r6  ; XREF OUT: 0x00003AB9:byte_3AB9
  FFF4C887  FBB268090000      mov.l   #byte_968, r11  ; XREF OUT: 0x00000968:byte_968
  FFF4C88D  FBA21D3B0000      mov.l   #byte_3B1D, r10  ; XREF OUT: 0x00003B1D:byte_3B1D
  FFF4C893  FB8264090000      mov.l   #byte_964, r8  ; XREF OUT: 0x00000964:byte_964
  FFF4C899  FB926C090000      mov.l   #byte_96C, r9  ; XREF OUT: 0x0000096C:byte_96C
loc_FFF4C89F:
  ; XREF IN: 0xFFF4C904(Code_Near_Jump)
  FFF4C89F  5861              movu.b  [r6], r1
  FFF4C8A1  7551FF            cmp     #-1, r1
  FFF4C8A4  2054              beq.b   loc_FFF4C8F8  ; XREF OUT: 0xFFF4C8F8:loc_FFF4C8F8
  FFF4C8A6  05FC0800          bsr.a   sub_FFF4D1A2  ; XREF OUT: 0xFFF4D1A2:sub_FFF4D1A2
  FFF4C8AA  EF17              mov.l   r1, r7
  FFF4C8AC  5861              movu.b  [r6], r1
  FFF4C8AE  05030900          bsr.a   sub_FFF4D1B1  ; XREF OUT: 0xFFF4D1B1:sub_FFF4D1B1
  FFF4C8B2  EF15              mov.l   r1, r5
  FFF4C8B4  7551FF            cmp     #-1, r1
  FFF4C8B7  1B                bne.s   loc_FFF4C8BA  ; XREF OUT: 0xFFF4C8BA:loc_FFF4C8BA
  FFF4C8B8  6605              mov.l   #0, r5
loc_FFF4C8BA:
  ; XREF IN: 0xFFF4C8B7(Code_Near_Jump)
  FFF4C8BA  C3B5              mov.b   r5, [r11]
  FFF4C8BC  6107              cmp     #0, r7
  FFF4C8BE  2014              beq.b   loc_FFF4C8D2  ; XREF OUT: 0xFFF4C8D2:loc_FFF4C8D2
  FFF4C8C0  58A5              movu.b  [r10], r5
  FFF4C8C2  6115              cmp     #1, r5
  FFF4C8C4  1A                bne.s   loc_FFF4C8CE  ; XREF OUT: 0xFFF4C8CE:loc_FFF4C8CE
  FFF4C8C5  EF71              mov.l   r7, r1
  FFF4C8C7  05F60800          bsr.a   sub_FFF4D1BD  ; XREF OUT: 0xFFF4D1BD:sub_FFF4D1BD
  FFF4C8CB  6101              cmp     #0, r1
  FFF4C8CD  1D                bne.s   loc_FFF4C8D2  ; XREF OUT: 0xFFF4C8D2:loc_FFF4C8D2
loc_FFF4C8CE:
  ; XREF IN: 0xFFF4C8C4(Code_Near_Jump)
  FFF4C8CE  F88401            mov.b   #1, [r8]
  FFF4C8D1  0C                bra.s   loc_FFF4C8D5  ; XREF OUT: 0xFFF4C8D5:loc_FFF4C8D5
loc_FFF4C8D2:
  ; XREF IN: 0xFFF4C8BE(Code_Near_Jump), 0xFFF4C8CD(Code_Near_Jump)
  FFF4C8D2  F88402            mov.b   #2, [r8]
loc_FFF4C8D5:
  ; XREF IN: 0xFFF4C8D1(Code_Near_Jump)
  FFF4C8D5  6040              sub     #4, sp
  FFF4C8D7  FBF2B3C20000      mov.l   #byte_C2B3, r15  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4C8DD  59F49B            movu.b  9Bh[r15], r4
  FFF4C8E0  F8090002          mov.w   #200h, 0Ch+var_C[sp]
  FFF4C8E4  6613              mov.l   #1, r3
  FFF4C8E6  EFD1              mov.l   r13, r1
  FFF4C8E8  EF72              mov.l   r7, r2
  FFF4C8EA  052332FE          bsr.a   sub_FFF2FB0D  ; XREF OUT: 0xFFF2FB0D:sub_FFF2FB0D
  FFF4C8EE  6240              add     #4, sp
  FFF4C8F0  EF91              mov.l   r9, r1
  FFF4C8F2  EF02              mov.l   sp, r2
  FFF4C8F4  6653              mov.l   #5, r3
  FFF4C8F6  7F8F              smovf
loc_FFF4C8F8:
  ; XREF IN: 0xFFF4C8A4(Code_Near_Jump)
  FFF4C8F8  6259              add     #5, r9
  FFF4C8FA  6218              add     #1, r8
  FFF4C8FC  621A              add     #1, r10
  FFF4C8FE  621B              add     #1, r11
  FFF4C900  6216              add     #1, r6
  FFF4C902  601C              sub     #1, r12
  FFF4C904  219B              bne.b   loc_FFF4C89F  ; XREF OUT: 0xFFF4C89F:loc_FFF4C89F
  FFF4C906  3F6D0A            rtsd    #28h, r6-r13
