
/// Module: nft
module nft::nft;

use std::string::{Self, String};
use sui::url::{Self, Url};

public struct NFT has key, store {
    id: UID,
    name: String,
    description: String,
    image_url: Url,
}

#[allow(lint(self_transfer))]
public fun mint_my_nft(ctx: &mut TxContext, name: String, description: vector<u8>, image_url: vector<u8>) {
    let sender = ctx.sender();
    let nft = NFT {
        id: object::new(ctx),
        name: name,
        description: string::utf8(description),
        image_url: url::new_unsafe_from_bytes(image_url),
    };
    
    transfer::transfer(nft, sender);
}

