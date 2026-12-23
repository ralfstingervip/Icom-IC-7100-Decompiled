; ============================================================================
; Function: sub_FFF55A86
; Address:  0xFFF55A86 - 0xFFF55AF7 (size=113 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF55A13 (sub_FFF55A13) [Code_Near_Call]
; ============================================================================

sub_FFF55A86:
  ; XREF IN: 0xFFF87678(Data_Offset), 0xFFF8768C(Data_Offset)
  FFF55A86  6E6C              pushm   r6-r12
  FFF55A88  398BFF            bsr.w   sub_FFF55A13  ; XREF OUT: 0xFFF55A13:sub_FFF55A13
  FFF55A8B  664C              mov.l   #4, r12
  FFF55A8D  FB627CF20000      mov.l   #byte_F27C, r6  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF55A93  FBA204090000      mov.l   #byte_904, r10  ; XREF OUT: 0x00000904:byte_904
  FFF55A99  FB92FC080000      mov.l   #byte_8FC, r9  ; XREF OUT: 0x000008FC:byte_8FC
  FFF55A9F  FB8208090000      mov.l   #byte_908, r8  ; XREF OUT: 0x00000908:byte_908
  FFF55AA5  FB7220F20000      mov.l   #byte_F220, r7  ; XREF OUT: 0x0000F220:byte_F220
  FFF55AAB  FBB210090000      mov.l   #byte_910, r11  ; XREF OUT: 0x00000910:byte_910
loc_FFF55AB1:
  ; XREF IN: 0xFFF55AF2(Code_Near_Jump)
  FFF55AB1  EFB1              mov.l   r11, r1
  FFF55AB3  754313            mov.l   #13h, r3
  FFF55AB6  754220            mov.l   #20h, r2 ; ' '
  FFF55AB9  7F88              sstr.b
  FFF55ABB  5864              movu.b  [r6], r4
  FFF55ABD  7554FF            cmp     #-1, r4
  FFF55AC0  201E              beq.b   loc_FFF55ADE  ; XREF OUT: 0xFFF55ADE:loc_FFF55ADE
  FFF55AC2  D394              mov.w   r4, [r9]
  FFF55AC4  F8A400            mov.b   #0, [r10]
  FFF55AC7  6114              cmp     #1, r4
  FFF55AC9  290B              blt.b   loc_FFF55AD4  ; XREF OUT: 0xFFF55AD4:loc_FFF55AD4
  FFF55ACB  714540            add     #40h, r4, r5 ; '@'
  FFF55ACE  C385              mov.b   r5, [r8]
  FFF55AD0  F984013A          mov.b   #3Ah, 1[r8] ; ':'
loc_FFF55AD4:
  ; XREF IN: 0xFFF55AC9(Code_Near_Jump)
  FFF55AD4  EFB1              mov.l   r11, r1
  FFF55AD6  EF72              mov.l   r7, r2
  FFF55AD8  754310            mov.l   #10h, r3
  FFF55ADB  7F8F              smovf
  FFF55ADD  0D                bra.s   loc_FFF55AE2  ; XREF OUT: 0xFFF55AE2:loc_FFF55AE2
loc_FFF55ADE:
  ; XREF IN: 0xFFF55AC0(Code_Near_Jump)
  FFF55ADE  F899FFFF          mov.w   #-1, [r9]
loc_FFF55AE2:
  ; XREF IN: 0xFFF55ADD(Code_Near_Jump)
  FFF55AE2  71BB13            add     #13h, r11, r11
  FFF55AE5  717710            add     #10h, r7, r7
  FFF55AE8  6228              add     #2, r8
  FFF55AEA  6229              add     #2, r9
  FFF55AEC  621A              add     #1, r10
  FFF55AEE  6216              add     #1, r6
  FFF55AF0  601C              sub     #1, r12
  FFF55AF2  21BF              bne.b   loc_FFF55AB1  ; XREF OUT: 0xFFF55AB1:loc_FFF55AB1
  FFF55AF4  3F6C07            rtsd    #1Ch, r6-r12
