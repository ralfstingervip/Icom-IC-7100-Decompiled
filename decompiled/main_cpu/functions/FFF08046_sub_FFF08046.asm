; ============================================================================
; Function: sub_FFF08046
; Address:  0xFFF08046 - 0xFFF080CC (size=134 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ABEE (sub_FFF1ABEE) [Code_Near_Call]
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A9AD (sub_FFF1A9AD) [Code_Near_Call]
;   -> 0xFFF3F409 (sub_FFF3F409) [Code_Near_Call]
;   -> 0xFFF2D01A (sub_FFF2D01A) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
; ============================================================================

sub_FFF08046:
  ; XREF IN: 0xFFF7D614(Data_Offset)
  FFF08046  6E67              pushm   r6-r7
  FFF08048  6080              sub     #8, sp
  FFF0804A  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF08050  5A45B105          movu.b  5B1h[r4], r5
  FFF08054  EF16              mov.l   r1, r6
  FFF08056  6627              mov.l   #2, r7
  FFF08058  6105              cmp     #0, r5
  FFF0805A  216D              bne.b   loc_FFF080C7  ; XREF OUT: 0xFFF080C7:loc_FFF080C7
  FFF0805C  054EB503          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF08060  6101              cmp     #0, r1
  FFF08062  2165              bne.b   loc_FFF080C7  ; XREF OUT: 0xFFF080C7:loc_FFF080C7
  FFF08064  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0806A  F457              btst    #7, [r5].b
  FFF0806C  215B              bne.b   loc_FFF080C7  ; XREF OUT: 0xFFF080C7:loc_FFF080C7
  FFF0806E  05C66803          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF08072  05A06903          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF08076  FBF2CBD50000      mov.l   #byte_D5CB, r15  ; XREF OUT: 0x0000D5CB:byte_D5CB
  FFF0807C  ECF2              mov.l   [r15], r2
  FFF0807E  EF01              mov.l   sp, r1
  FFF08080  6653              mov.l   #5, r3
  FFF08082  05882901          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF08086  5B63              movu.b  r6, r3
  FFF08088  FB22C5890000      mov.l   #byte_89C5, r2  ; XREF OUT: 0x000089C5:byte_89C5
  FFF0808E  710103            add     #8+var_5, sp, r1
  FFF08091  055D2B01          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF08095  EF01              mov.l   sp, r1
  FFF08097  6652              mov.l   #5, r2
  FFF08099  053A2A01          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF0809D  6101              cmp     #0, r1
  FFF0809F  2028              beq.b   loc_FFF080C7  ; XREF OUT: 0xFFF080C7:loc_FFF080C7
  FFF080A1  EF01              mov.l   sp, r1
  FFF080A3  050A2901          bsr.a   sub_FFF1A9AD  ; XREF OUT: 0xFFF1A9AD:sub_FFF1A9AD
  FFF080A7  EF16              mov.l   r1, r6
  FFF080A9  6601              mov.l   #0, r1
  FFF080AB  055E7303          bsr.a   sub_FFF3F409  ; XREF OUT: 0xFFF3F409:sub_FFF3F409
  FFF080AF  4716              cmp     r1, r6
  FFF080B1  2416              bgtu.b  loc_FFF080C7  ; XREF OUT: 0xFFF080C7:loc_FFF080C7
  FFF080B3  FBF2CBD50000      mov.l   #byte_D5CB, r15  ; XREF OUT: 0x0000D5CB:byte_D5CB
  FFF080B9  E3F6              mov.l   r6, [r15]
  FFF080BB  6621              mov.l   #2, r1
  FFF080BD  055D4F02          bsr.a   sub_FFF2D01A  ; XREF OUT: 0xFFF2D01A:sub_FFF2D01A
  FFF080C1  05E74403          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
  FFF080C5  6607              mov.l   #0, r7
loc_FFF080C7:
  ; XREF IN: 0xFFF0805A(Code_Near_Jump), 0xFFF08062(Code_Near_Jump), 0xFFF0806C(Code_Near_Jump), 0xFFF0809F(Code_Near_Jump), 0xFFF080B1(Code_Near_Jump)
  FFF080C7  EF71              mov.l   r7, r1
  FFF080C9  3F6704            rtsd    #10h, r6-r7
