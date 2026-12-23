; ============================================================================
; Function: sub_FFF7302B
; Address:  0xFFF7302B - 0xFFF730B0 (size=133 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF737D5 (sub_FFF736DD) [Code_Near_Call]
;   <- 0xFFF73AC1 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF75468 (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF756DE (sub_FFF7563D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7271A (sub_FFF7271A) [Code_Near_Call]
;   -> 0xFFF72F1A (sub_FFF72F1A) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF7302B:
  ; XREF IN: 0xFFF737D5(Code_Near_Call), 0xFFF73AC1(Code_Near_Call), 0xFFF75468(Code_Near_Call), 0xFFF756DE(Code_Near_Call)
  FFF7302B  6E6B              pushm   r6-r11
  FFF7302D  7100EC            add     #-14h, sp, sp
  FFF73030  6608              mov.l   #0, r8
  FFF73032  E308              mov.l   r8, 14h+var_14[sp]
  FFF73034  AB1D              mov.l   34h[r1], r5
  FFF73036  EF3B              mov.l   r3, r11
  FFF73038  EF2A              mov.l   r2, r10
  FFF7303A  EF19              mov.l   r1, r9
  FFF7303C  AFD6              mov.l   78h[r5], r6
  FFF7303E  3E0100            mov.l   #0, 14h+var_10[sp]
  FFF73041  6104              cmp     #0, r4
  FFF73043  201D              beq.b   locret_FFF73060  ; XREF OUT: 0xFFF73060:locret_FFF73060
  FFF73045  EF03              mov.l   sp, r3
  FFF73047  7142FF            add     #-1, r4, r2
  FFF7304A  EF91              mov.l   r9, r1
  FFF7304C  39CEF6            bsr.w   sub_FFF7271A  ; XREF OUT: 0xFFF7271A:sub_FFF7271A
  FFF7304F  711800            add     #0, r1, r8
  FFF73052  200E              beq.b   locret_FFF73060  ; XREF OUT: 0xFFF73060:locret_FFF73060
  FFF73054  EC05              mov.l   14h+var_14[sp], r5
  FFF73056  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF7305C  1C                bne.s   locret_FFF73060  ; XREF OUT: 0xFFF73060:locret_FFF73060
  FFF7305D  F80600            mov.l   #0, 14h+var_14[sp]
locret_FFF73060:
  ; XREF IN: 0xFFF73043(Code_Near_Jump), 0xFFF73052(Code_Near_Jump), 0xFFF7305C(Code_Near_Jump)
  FFF73060  AF65              mov.l   70h[r6], r5
  FFF73062  6135              cmp     #3, r5
  FFF73064  210E              bne.b   loc_FFF73072  ; XREF OUT: 0xFFF73072:loc_FFF73072
  FFF73066  BB6D              movu.w  1Ah[r6], r5
  FFF73068  7C75              btst    #7, r5
  FFF7306A  10                beq.s   loc_FFF73072  ; XREF OUT: 0xFFF73072:loc_FFF73072
  FFF7306B  64F5              and     #0Fh, r5
  FFF7306D  EF57              mov.l   r5, r7
  FFF7306F  6616              mov.l   #1, r6
  FFF73071  09                bra.s   loc_FFF7307A  ; XREF OUT: 0xFFF7307A:loc_FFF7307A
loc_FFF73072:
  ; XREF IN: 0xFFF73064(Code_Near_Jump), 0xFFF7306A(Code_Near_Jump)
  FFF73072  6607              mov.l   #0, r7
  FFF73074  B2EE              movu.b  0Bh[r6], r6
loc_FFF73076:
  ; XREF IN: 0xFFF73096(Code_Near_Jump), 0xFFF7309A(Code_Near_Jump), 0xFFF7309E(Code_Near_Jump)
  FFF73076  6106              cmp     #0, r6
  FFF73078  2B28              ble.b   loc_FFF730A0  ; XREF OUT: 0xFFF730A0:loc_FFF730A0
loc_FFF7307A:
  ; XREF IN: 0xFFF73071(Code_Near_Jump)
  FFF7307A  6016              sub     #1, r6
  FFF7307C  7EA7              push.l  r7
  FFF7307E  710508            add     #18h+var_10, sp, r5
  FFF73081  7EA5              push.l  r5
  FFF73083  7EA6              push.l  r6
  FFF73085  A88C              mov.l   20h+var_14[sp], r4
  FFF73087  EF91              mov.l   r9, r1
  FFF73089  EFA2              mov.l   r10, r2
  FFF7308B  EFB3              mov.l   r11, r3
  FFF7308D  398DFE            bsr.w   sub_FFF72F1A  ; XREF OUT: 0xFFF72F1A:sub_FFF72F1A
  FFF73090  62C0              add     #0Ch, sp
  FFF73092  6217              add     #1, r7
  FFF73094  6108              cmp     #0, r8
  FFF73096  21E0              bne.b   loc_FFF73076  ; XREF OUT: 0xFFF73076:loc_FFF73076
  FFF73098  6101              cmp     #0, r1
  FFF7309A  20DC              beq.b   loc_FFF73076  ; XREF OUT: 0xFFF73076:loc_FFF73076
  FFF7309C  EF18              mov.l   r1, r8
  FFF7309E  2ED8              bra.b   loc_FFF73076  ; XREF OUT: 0xFFF73076:loc_FFF73076
loc_FFF730A0:
  ; XREF IN: 0xFFF73078(Code_Near_Jump)
  FFF730A0  710104            add     #14h+var_10, sp, r1
  FFF730A3  39C3EF            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF730A6  6108              cmp     #0, r8
  FFF730A8  1B                bne.s   loc_FFF730AB  ; XREF OUT: 0xFFF730AB:loc_FFF730AB
  FFF730A9  EF18              mov.l   r1, r8
loc_FFF730AB:
  ; XREF IN: 0xFFF730A8(Code_Near_Jump)
  FFF730AB  EF81              mov.l   r8, r1
  FFF730AD  3F6B0B            rtsd    #2Ch, r6-r11
