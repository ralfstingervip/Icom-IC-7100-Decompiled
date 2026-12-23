; ============================================================================
; Function: sub_FFF36DD6
; Address:  0xFFF36DD6 - 0xFFF36DF5 (size=31 bytes, chunks=1)
; Callers (40):
;   <- 0xFFF04CE8 (sub_FFF04CD1) [Code_Near_Call]
;   <- 0xFFF04DAD (sub_FFF04D5B) [Code_Near_Call]
;   <- 0xFFF0519F (sub_FFF05171) [Code_Near_Call]
;   <- 0xFFF0723F (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF0BC60 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0F6AA (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F6F4 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F75C (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF1096E (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF17DBB (sub_FFF17D8D) [Code_Near_Call]
;   <- 0xFFF1E9E9 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF21101 (sub_FFF210FB) [Code_Near_Call]
;   <- 0xFFF21736 (sub_FFF21736) [Code_Near_Call]
;   <- 0xFFF25531 (sub_FFF25502) [Code_Near_Call]
;   <- 0xFFF27B4F (sub_FFF27B3C) [Code_Near_Call]
;   <- 0xFFF2807F (sub_FFF28066) [Code_Near_Call]
;   <- 0xFFF28D27 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF3A26B (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3AD6F (sub_FFF3AD60) [Code_Near_Call]
;   <- 0xFFF3AD83 (sub_FFF3AD60) [Code_Near_Call]
;   <- 0xFFF3AFED (sub_FFF3AFD6) [Code_Near_Call]
;   <- 0xFFF3C2B1 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3D595 (sub_FFF3D58B) [Code_Near_Call]
;   <- 0xFFF413FD (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF414C9 (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF415D8 (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF423E3 (sub_FFF423C3) [Code_Near_Call]
;   <- 0xFFF42A7D (sub_FFF42A6F) [Code_Near_Call]
;   <- 0xFFF43892 (sub_FFF43863) [Code_Near_Call]
;   <- 0xFFF442B1 (sub_FFF44226) [Code_Near_Call]
;   <- 0xFFF46337 (sub_FFF46310) [Code_Near_Call]
;   <- 0xFFF4B841 (sub_FFF380FB) [Code_Near_Call]
;   <- 0xFFF4E6B4 (sub_FFF4E6B0) [Code_Near_Call]
;   <- 0xFFF4E91D (sub_FFF4E912) [Code_Near_Call]
;   <- 0xFFF664D3 (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF6851B (sub_FFF68513) [Code_Near_Call]
;   <- 0xFFF689CB (sub_FFF68976) [Code_Near_Call]
;   <- 0xFFF6F19B (sub_FFF6F186) [Code_Near_Call]
;   <- 0xFFF6F1C8 (sub_FFF6F1C6) [Code_Near_Call]
;   <- 0xFFF6F4B3 (sub_FFF6F48C) [Code_Near_Call]
; ============================================================================

sub_FFF36DD6:
  ; XREF IN: 0xFFF04CE8(Code_Near_Call), 0xFFF04DAD(Code_Near_Call), 0xFFF0519F(Code_Near_Call), 0xFFF0723F(Code_Near_Call), 0xFFF0BC60(Code_Near_Call), 0xFFF0F6AA(Code_Near_Call), 0xFFF0F6F4(Code_Near_Call), 0xFFF0F75C(Code_Near_Call), ... (+32)
  FFF36DD6  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36DDC  594534            movu.b  34h[r4], r5
  FFF36DDF  6601              mov.l   #0, r1
  FFF36DE1  6865              shlr    #6, r5
  FFF36DE3  5B55              movu.b  r5, r5
  FFF36DE5  6105              cmp     #0, r5
  FFF36DE7  200D              beq.b   loc_FFF36DF4  ; XREF OUT: 0xFFF36DF4:loc_FFF36DF4
  FFF36DE9  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36DEF  F457              btst    #7, [r5].b
  FFF36DF1  13                beq.s   loc_FFF36DF4  ; XREF OUT: 0xFFF36DF4:loc_FFF36DF4
  FFF36DF2  6611              mov.l   #1, r1
loc_FFF36DF4:
  ; XREF IN: 0xFFF36DE7(Code_Near_Jump), 0xFFF36DF1(Code_Near_Jump)
  FFF36DF4  02                rts
