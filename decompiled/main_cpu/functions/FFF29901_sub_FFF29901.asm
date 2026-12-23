; ============================================================================
; Function: sub_FFF29901
; Address:  0xFFF29901 - 0xFFF2997A (size=121 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF29414 (sub_FFF29371) [Code_Near_Jump]
;   <- 0xFFF294E0 (sub_FFF29487) [Code_Near_Call]
; ============================================================================

sub_FFF29901:
  ; XREF IN: 0xFFF29414(Code_Near_Jump), 0xFFF294E0(Code_Near_Call)
  FFF29901  6E68              pushm   r6-r8
  FFF29903  72007CFF          add     #-84h, sp, sp
  FFF29907  EF18              mov.l   r1, r8
  FFF29909  EF01              mov.l   sp, r1
  FFF2990B  754384            mov.l   #-7Ch, r3
  FFF2990E  EF82              mov.l   r8, r2
  FFF29910  FB726C060000      mov.l   #byte_66C, r7  ; XREF OUT: 0x0000066C:byte_66C
  FFF29916  EF06              mov.l   sp, r6
  FFF29918  7F8F              smovf
  FFF2991A  FD2A61            mov.l   [r6+], r1
  FFF2991D  FD2A72            mov.l   [r7+], r2
  FFF29920  FD2A63            mov.l   [r6+], r3
  FFF29923  FD2A74            mov.l   [r7+], r4
loc_FFF29926:
  ; XREF IN: 0xFFF29972(Code_Near_Jump)
  FFF29926  4723              cmp     r2, r3
  FFF29928  233D              bltu.b  loc_FFF29965  ; XREF OUT: 0xFFF29965:loc_FFF29965
  FFF2992A  4714              cmp     r1, r4
  FFF2992C  2332              bltu.b  loc_FFF2995E  ; XREF OUT: 0xFFF2995E:loc_FFF2995E
  FFF2992E  4721              cmp     r2, r1
  FFF29930  2205              bgeu.b  loc_FFF29935  ; XREF OUT: 0xFFF29935:loc_FFF29935
  FFF29932  E382              mov.l   r2, [r8]
  FFF29934  0B                bra.s   loc_FFF29937  ; XREF OUT: 0xFFF29937:loc_FFF29937
loc_FFF29935:
  ; XREF IN: 0xFFF29930(Code_Near_Jump)
  FFF29935  E381              mov.l   r1, [r8]
loc_FFF29937:
  ; XREF IN: 0xFFF29934(Code_Near_Jump)
  FFF29937  6248              add     #4, r8
  FFF29939  4734              cmp     r3, r4
  FFF2993B  2205              bgeu.b  loc_FFF29940  ; XREF OUT: 0xFFF29940:loc_FFF29940
  FFF2993D  E384              mov.l   r4, [r8]
  FFF2993F  0B                bra.s   loc_FFF29942  ; XREF OUT: 0xFFF29942:loc_FFF29942
loc_FFF29940:
  ; XREF IN: 0xFFF2993B(Code_Near_Jump)
  FFF29940  E383              mov.l   r3, [r8]
loc_FFF29942:
  ; XREF IN: 0xFFF2993F(Code_Near_Jump)
  FFF29942  EC75              mov.l   [r7], r5
  FFF29944  6248              add     #4, r8
  FFF29946  4735              cmp     r3, r5
  FFF29948  2406              bgtu.b  loc_FFF2994E  ; XREF OUT: 0xFFF2994E:loc_FFF2994E
  FFF2994A  EF51              mov.l   r5, r1
  FFF2994C  2E12              bra.b   loc_FFF2995E  ; XREF OUT: 0xFFF2995E:loc_FFF2995E
loc_FFF2994E:
  ; XREF IN: 0xFFF29948(Code_Near_Jump)
  FFF2994E  EC65              mov.l   [r6], r5
  FFF29950  4745              cmp     r4, r5
  FFF29952  2406              bgtu.b  loc_FFF29958  ; XREF OUT: 0xFFF29958:loc_FFF29958
  FFF29954  EF52              mov.l   r5, r2
  FFF29956  2E0F              bra.b   loc_FFF29965  ; XREF OUT: 0xFFF29965:loc_FFF29965
loc_FFF29958:
  ; XREF IN: 0xFFF29952(Code_Near_Jump)
  FFF29958  FD2A61            mov.l   [r6+], r1
  FFF2995B  FD2A63            mov.l   [r6+], r3
loc_FFF2995E:
  ; XREF IN: 0xFFF2992C(Code_Near_Jump), 0xFFF2994C(Code_Near_Jump)
  FFF2995E  FD2A72            mov.l   [r7+], r2
  FFF29961  FD2A74            mov.l   [r7+], r4
  FFF29964  0F                bra.s   loc_FFF2996B  ; XREF OUT: 0xFFF2996B:loc_FFF2996B
loc_FFF29965:
  ; XREF IN: 0xFFF29928(Code_Near_Jump), 0xFFF29956(Code_Near_Jump)
  FFF29965  FD2A61            mov.l   [r6+], r1
  FFF29968  FD2A63            mov.l   [r6+], r3
loc_FFF2996B:
  ; XREF IN: 0xFFF29964(Code_Near_Jump)
  FFF2996B  7502FF            cmp     #-1, r2
  FFF2996E  16                beq.s   loc_FFF29974  ; XREF OUT: 0xFFF29974:loc_FFF29974
  FFF2996F  7501FF            cmp     #-1, r1
  FFF29972  21B4              bne.b   loc_FFF29926  ; XREF OUT: 0xFFF29926:loc_FFF29926
loc_FFF29974:
  ; XREF IN: 0xFFF2996E(Code_Near_Jump)
  FFF29974  F886FF            mov.l   #-1, [r8]
  FFF29977  3F6824            rtsd    #90h, r6-r8
