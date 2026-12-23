; ============================================================================
; Function: sub_FFF6BC31
; Address:  0xFFF6BC31 - 0xFFF6BC85 (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33BDF (sub_FFF33A74) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5D17C (sub_FFF5D17C) [Code_Near_Call]
; ============================================================================

sub_FFF6BC31:
  ; XREF IN: 0xFFF33BDF(Code_Near_Call)
  FFF6BC31  6E68              pushm   r6-r8
  FFF6BC33  EF18              mov.l   r1, r8
  FFF6BC35  5B27              movu.b  r2, r7
  FFF6BC37  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6BC3D  6602              mov.l   #0, r2
  FFF6BC3F  FB36FF            mov.l   #-1, r3
  FFF6BC42  7F80              suntil.b
  FFF6BC44  FB66FE            mov.l   #-2, r6
  FFF6BC47  4336              sub     r3, r6
  FFF6BC49  EF73              mov.l   r7, r3
  FFF6BC4B  EF81              mov.l   r8, r1
  FFF6BC4D  6602              mov.l   #0, r2
  FFF6BC4F  7F88              sstr.b
  FFF6BC51  FB22B9F2F9FF      mov.l   #aWav_0, r2; "WAV"  ; XREF OUT: 0xFFF9F2B9:aWav_0
  FFF6BC57  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6BC5D  5B63              movu.b  r6, r3
  FFF6BC5F  051D15FF          bsr.a   sub_FFF5D17C  ; XREF OUT: 0xFFF5D17C:sub_FFF5D17C
  FFF6BC63  6101              cmp     #0, r1
  FFF6BC65  13                beq.s   loc_FFF6BC68  ; XREF OUT: 0xFFF6BC68:loc_FFF6BC68
  FFF6BC66  EF16              mov.l   r1, r6
loc_FFF6BC68:
  ; XREF IN: 0xFFF6BC65(Code_Near_Jump)
  FFF6BC68  5B66              movu.b  r6, r6
  FFF6BC6A  FC1767            min     r6, r7
  FFF6BC6D  EF81              mov.l   r8, r1
  FFF6BC6F  5B73              movu.b  r7, r3
  FFF6BC71  FB22D81A0000      mov.l   #byte_1AD8, r2  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6BC77  4B38              add     r3, r8
  FFF6BC79  7F87              smovu
  FFF6BC7B  6602              mov.l   #0, r2
  FFF6BC7D  FF0138            sub     r3, r8, r1
  FFF6BC80  7F88              sstr.b
  FFF6BC82  3F6803            rtsd    #0Ch, r6-r8
