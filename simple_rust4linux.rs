// SPDX-License-Identifier: GPL-2.0

//! Simple Rust4Linux module for training
//!
//! This doc comment is mandatory required in Rust4Linux.
//! If this comment is missing, "-D missing-docs" error will happen.
//! This module is based on samples/rust.

use kernel::prelude::*;

module! {
    type: SimpleRust4Linux,
    name: "simple_rust4linux",
    author: "Kazuyoshi Akiyama<akiyama.kazuyoshi.64w@kyoto-u.jp>",
    description: "Simple Rust4Linux module for training",
    license: "GPL",
}

struct SimpleRust4Linux {
    numbers: Vec<i32>,
}

impl kernel::Module for SimpleRust4Linux {
    fn init(_module: &'static ThisModule) -> Result<Self> {
        pr_info!("Init: SimpleRust4Linux({})\n",
            if cfg!(MODULE) { "module" } else { "built-in" });

        let mut numbers = Vec::new();
        numbers.try_push(72)?;
        numbers.try_push(108)?;
        numbers.try_push(200)?;

        Ok(SimpleRust4Linux { numbers })
    }
}

impl Drop for SimpleRust4Linux {
    fn drop(&mut self) {
        pr_info!("numbers: {:?}\n", self.numbers);
        pr_info!("Drop: SimpleRust4Linux\n");
    }
}
